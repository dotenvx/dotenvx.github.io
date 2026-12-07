# Validate the actual production HTML, including pages added in the future.
# Run after JEKYLL_ENV=production bundle exec jekyll build.
require "bundler/setup"
require "nokogiri"
require "json"
require "uri"
require "yaml"

root = File.expand_path(ARGV.fetch(0, "_site"))
config = YAML.safe_load(File.read(File.expand_path("../_config.yml", __dir__)))
origin = config.fetch("url")
errors = []
titles = Hash.new { |hash, key| hash[key] = [] }
canonicals = {}
indexable = []
noindex_urls = []
files = Dir[File.join(root, "**/*.html")]
abort "No built HTML found in #{root}" if files.empty?
sitemap = Nokogiri::XML(File.read(File.join(root, "sitemap.xml"))) { |options| options.strict }
locations = sitemap.xpath("//*[local-name()='loc']").map(&:text)
errors << "Duplicate sitemap URLs" unless locations.uniq == locations

files.each do |file|
  path = file.delete_prefix(root)
  html = Nokogiri::HTML(File.read(file))
  canonical = html.at_css('link[rel="canonical"]')&.[]("href")
  if html.at_css('meta[http-equiv="refresh"]')
    errors << "#{path}: redirect canonical must be absolute" unless canonical.to_s.match?(%r{\Ahttps?://})
    next
  end
  errors << "#{path}: expected a redirect at the former preview URL" if path.start_with?("/v2/") && path != "/v2/index.html"
  errors << "#{path}: expected the public main layout" unless html.at_css("main.main")
  if html.at_css('meta[name="robots"]')&.[]("content").to_s.include?("noindex")
    noindex_urls << canonical
    next
  end
  indexable << path
  {
    "head > title" => "text",
    'meta[name="description"]' => "content",
    'meta[property="og:title"]' => "content",
    'meta[property="og:description"]' => "content",
    'meta[name="twitter:title"]' => "content",
    'meta[name="twitter:description"]' => "content",
    'link[rel="canonical"]' => "href"
  }.each do |selector, attribute|
    nodes = html.css(selector)
    value = attribute == "text" ? nodes.first&.text : nodes.first&.[](attribute)
    errors << "#{path}: expected one nonempty #{selector}" unless nodes.size == 1 && !value.to_s.strip.empty?
  end
  og_images = html.css('meta[property="og:image"]').map { |node| node["content"] }
  twitter_images = html.css('meta[property="twitter:image"], meta[name="twitter:image"]').map { |node| node["content"] }
  if og_images != twitter_images || og_images.size > 1 || og_images.any? { |url| !url.to_s.match?(%r{\Ahttps?://}) }
    errors << "#{path}: expected matching absolute Open Graph and Twitter images, or neither"
  end
  errors << "#{path}: uses the retired default share image" if og_images.include?("#{origin}/og-image.png")
  title = html.at_css("head > title")&.text.to_s
  titles[title] << path
  errors << "#{path}: expected one H1" unless html.css("h1").size == 1
  errors << "#{path}: generic description" if html.at_css('meta[name="description"]')&.[]("content") == config["description"]
  errors << "#{path}: canonical must use production origin" unless canonical.to_s.start_with?("#{origin}/")
  errors << "#{path}: canonical contains index.html" if canonical.to_s.end_with?("/index.html")
  errors << "#{path}: missing from sitemap" unless locations.include?(canonical)
  errors << "#{path}: duplicate canonical with #{canonicals[canonical]}" if canonicals.key?(canonical)
  canonicals[canonical] = path
  schemas = html.css('script[type="application/ld+json"]').filter_map do |script|
    JSON.parse(script.text)
  rescue JSON::ParserError => error
    errors << "#{path}: invalid JSON-LD: #{error.message}"
    nil
  end
  errors << "#{path}: missing structured data" if schemas.empty?
  breadcrumb = schemas.find { |schema| schema["@type"] == "BreadcrumbList" }
  if breadcrumb
    errors << "#{path}: missing visible breadcrumb navigation" unless html.at_css('nav[aria-label="Breadcrumb"]')
    items = breadcrumb.fetch("itemListElement")
    errors << "#{path}: invalid breadcrumb positions" unless items.map { |item| item["position"] } == (1..items.size).to_a
    errors << "#{path}: breadcrumb must end at canonical" unless items.last["item"] == canonical
    errors << "#{path}: duplicate breadcrumbs" unless items.map { |item| item["item"] }.uniq.size == items.size
    items.each do |item|
      errors << "#{path}: breadcrumb target absent from sitemap: #{item['item']}" unless locations.include?(item["item"])
    end
  end
end

titles.each { |title, paths| errors << "Duplicate title #{title.inspect}: #{paths.join(', ')}" if paths.size > 1 }
noindex_urls.each { |url| errors << "Noindex URL in sitemap: #{url}" if locations.include?(url) }
locations.each do |url|
  errors << "Non-production sitemap URL: #{url}" unless url.start_with?("#{origin}/")
  errors << "Sitemap contains a redirect or missing page: #{url}" unless canonicals.key?(url) || (URI(url).path.end_with?(".pdf") && File.file?(File.join(root, URI(url).path)))
end
robots = File.read(File.join(root, "robots.txt"))
errors << "robots.txt must advertise production sitemap" unless robots.include?("Sitemap: #{origin}/sitemap.xml")
errors << "robots.txt blocks entire site" if robots.match?(%r{^Disallow:\s*/\s*$})
%w[/404.html /search/index.html /banner.html].each do |path|
  html = Nokogiri::HTML(File.read(File.join(root, path)))
  errors << "#{path}: expected noindex" unless html.at_css('meta[name="robots"]')&.[]("content").to_s.include?("noindex")
end
feed = Nokogiri::XML(File.read(File.join(root, "feed.xml"))) { |options| options.strict }
feed.xpath("//*[local-name()='entry']/*[local-name()='content']").each do |entry|
  body = Nokogiri::HTML.fragment(entry.text)
  if body.at_css(".main-post-footer, .main-markdown-syntax, form[data-newsletter-form]")
    errors << "Blog feed includes page layout markup"
  end
end
command_pages = 0
Dir[File.expand_path("../docs/cli/**/*.md", __dir__)].each do |source|
  metadata = YAML.safe_load(File.read(source).split(/^---\s*$/, 3).fetch(1))
  next unless metadata["doc_type"] == "cli" && !metadata["redirect_to"]
  command = metadata.fetch("command_heading", metadata["command"])
  next unless command

  path = metadata.fetch("permalink")
  html = Nokogiri::HTML(File.read(File.join(root, path, "index.html")))
  heading = html.at_css("h1")
  heading&.css('[aria-hidden="true"]')&.remove
  expected_heading = command
  expected_title = "$ #{command} · Dotenvx Docs"
  actual = heading&.text&.strip
  errors << "#{path}: expected H1 #{expected_heading.inspect}, got #{actual.inspect}" unless actual == expected_heading
  errors << "#{path}: incorrect command title" unless html.at_css("head > title")&.text == expected_title
  command_pages += 1
end
puts "Checked rendered headings and titles on #{command_pages} CLI command pages."
abort errors.join("\n") unless errors.empty?
puts "SEO passed: #{indexable.size} indexable pages; unique titles and canonicals, descriptions, H1s, social metadata, structured data, sitemap, robots, and noindex rules."
