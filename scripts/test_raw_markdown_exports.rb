require 'minitest/autorun'
require 'yaml'

class RawMarkdownExportsTest < Minitest::Test
  ROOT = File.expand_path('..', __dir__)
  destination = ARGV.shift unless ARGV.first.to_s.start_with?('-')
  DESTINATION = File.expand_path(destination || File.join(ROOT, '_site'))

  def export(path)
    text = File.read(File.join(DESTINATION, path), encoding: 'UTF-8')
    assert text.start_with?("\uFEFF"), "#{path} is missing its UTF-8 marker"
    text.delete_prefix("\uFEFF")
  end

  def test_homepage_and_install_resolve_shared_install_command
    methods = YAML.load_file(File.join(ROOT, '_data/install_methods.yml'))
    cli = methods.find { |method| method.fetch('name') == 'CLI' }
    block = "```console\n$ #{cli.fetch('command')}\n```"
    home = export('index.md')
    assert home.start_with?("# Dotenvx\n\n")
    assert_includes home, '[Quickstart](/docs/quickstart/)'
    assert_includes home, block
    assert_includes export('docs/install.md'), block
  end

  def test_github_actions_export_preserves_literal_workflow
    source = File.read(File.join(ROOT, 'docs/github-actions.md'))
    workflow = source[/^```yaml\n.*?^```$/m]
    refute_nil workflow
    markdown = export('docs/github-actions.md')
    assert_includes markdown, workflow
    refute_match(/\{%|\{:|^permalink:/, markdown)
  end

  def test_side_path_export_includes_parent_link_and_secret_component
    source = File.read(File.join(ROOT, 'docs/side-paths/nextjs-deploy-private-key.md'))
    component = source.match(/include components\/design-secrets-artifact\.html key="([^"]+)" value="([^"]+)"/)
    refute_nil component
    markdown = export('docs/nextjs/deploy-private-key.md')
    assert_includes markdown, '[← Back to Next.js](/docs/nextjs/#production)'
    assert_includes markdown, "```dotenv\n#{component[1]}=\"#{component[2]}\"\n```"
  end

  def test_markdown_aliases_have_the_same_content_as_the_current_page
    guide = export('docs/nextjs.md')
    %w[docs/nextjs/index.md v2/docs/nextjs.md v2/docs/nextjs/index.md].each do |path|
      assert_equal guide, export(path), path
    end
    assert_equal export('docs/install.md'), export('docs/quickstart/install-alternatives.md')
  end

  def test_declared_guide_downloads_match_their_directory_exports
    Dir.glob(File.join(ROOT, 'docs/**/*.md')).each do |source|
      url = YAML.load_file(source)&.[]('markdown_url')
      next unless url

      path = url.delete_prefix('/')
      assert_equal export(path), export("#{path.delete_suffix('.md')}/index.md"), url
    end
  end
end
