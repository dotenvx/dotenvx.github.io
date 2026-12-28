# Sets site.data.pulse: the last 30 days of commits, releases, posts and changelog entries.
# The homepage line and /pulse/ use it. Reads public sources only, and never commit messages.
# When GitHub or npm can't be reached, the site still builds without that part.
require "json"
require "net/http"
require "time"
require "tzinfo"

module Pulse
  REPOS = %w[dotenvx/dotenvx dotenvx/dotenvx.github.io].freeze
  PACKAGE = "@dotenvx/dotenvx"
  ZONE = TZInfo::Timezone.get("America/Los_Angeles")
  DAYS = 30

  module_function

  def build(site)
    today = day(Time.now)
    dates = ((today - DAYS + 1)..today).to_a
    commits = (@commits ||= {})[today] ||= commits_by_day(dates.first)
    releases = (@releases ||= {})[today] ||= releases_by_day
    counts = commits && dates.map { |date| commits.fetch(date, 0) }
    entries = releases.map { |date, versions| [date, 0, "Released #{sentence(versions)}"] } +
              site.posts.docs.reject { |post| post.data["draft"] }.map { |post| [post.date.to_date, 1, "Wrote [#{post.data['title']}](#{post.url})"] } +
              site.data["changelog"].map { |entry| [entry["date"], 2, changelog(entry)] }
    entries = entries.select { |date, *| dates.include?(date) }.sort_by.with_index { |(date, kind, _), i| [-date.jd, kind, i] }
    recent = today - 6

    {
      "line" => counts && wave(counts, 210, 22, 1.5, 3),
      "image" => counts && wave(counts, 660, 170, 4, 10),
      "latest_date" => releases.find { |_, versions| versions.include?(site.data["latest_release"]) }&.first,
      "periods" => [
        period("Last 7 days", recent, dates, counts, releases, site, entries.select { |date, *| date >= recent }),
        period("Last 30 days", dates.first, dates, counts, releases, site, entries.select { |date, *| date < recent })
      ]
    }
  end

  def period(title, from, dates, counts, releases, site, entries)
    range = from..dates.last
    summary = [
      plural(releases.sum { |date, versions| range.cover?(date) ? versions.size : 0 }, "release"),
      plural(site.posts.docs.count { |post| !post.data["draft"] && range.cover?(post.date.to_date) }, "post"),
      plural(counts ? counts.last((dates.last - from).to_i + 1).sum : 0, "commit")
    ].compact.join(" · ")
    { "title" => title, "summary" => summary, "entries" => entries.map { |date, _, text| { "date" => date, "text" => text } } }
  end

  # One square pulse per day. Busier days are taller, quiet days are flat.
  def wave(counts, width, height, stroke, least)
    step = width / counts.size.to_f
    base = height - stroke
    max = [counts.max, 1].max
    counts.each_with_index.reduce("M0 #{base}") do |path, (count, i)|
      x = i * step
      next path + "H#{(x + step).round(2)}" if count.zero?

      top = base - [Math.sqrt(count / max.to_f) * (height - 2 * stroke), least].max
      path + "H#{(x + step * 0.2).round(2)}V#{top.round(2)}H#{(x + step * 0.7).round(2)}V#{base}H#{(x + step).round(2)}"
    end
  end

  def commits_by_day(from)
    since = ZONE.local_to_utc(Time.utc(from.year, from.month, from.day)).iso8601
    token = ENV["GITHUB_TOKEN"].to_s
    headers = token.empty? ? {} : { "Authorization" => "Bearer #{token}" }
    REPOS.each_with_object(Hash.new(0)) do |repo, days|
      (1..).each do |page|
        list = get("https://api.github.com/repos/#{repo}/commits?since=#{since}&per_page=100&page=#{page}", headers)
        list.each { |item| days[day(Time.parse(item.dig("commit", "committer", "date")))] += 1 }
        break if list.size < 100
      end
    end
  rescue StandardError => e
    Jekyll.logger.warn "Pulse:", "no commits (#{e.message})"
    nil
  end

  # Newest first, with the newest version first within a day.
  def releases_by_day
    get("https://registry.npmjs.org/#{PACKAGE}").fetch("time")
      .select { |version, _| version.match?(/\A[1-9]\d*\.\d+\.\d+(-[0-9A-Za-z.]+)?\z/) }
      .sort_by { |_, time| time }.reverse
      .group_by { |_, time| day(Time.parse(time)) }
      .transform_values { |list| list.map(&:first) }
  rescue StandardError => e
    Jekyll.logger.warn "Pulse:", "no releases (#{e.message})"
    {}
  end

  def get(url, headers = {})
    uri = URI(url)
    response = Net::HTTP.start(uri.host, uri.port, :ENV, use_ssl: true, open_timeout: 5, read_timeout: 10) do |http|
      http.get(uri.request_uri, headers)
    end
    response.value
    JSON.parse(response.body)
  end

  def day(time)
    ZONE.utc_to_local(time.getutc).to_date
  end

  def sentence(versions)
    links = versions.map { |version| "[#{version}](https://www.npmjs.com/package/#{PACKAGE}/v/#{version})" }
    links.size > 1 ? "#{links[0..-2].join(', ')} and #{links.last}" : links.first
  end

  def changelog(entry)
    return entry["summary"] if entry["url"].to_s.empty?

    text = entry["link"] || entry["summary"]
    entry["summary"].sub(text) { "[#{text}](#{entry['url']})" }
  end

  def plural(count, word)
    "#{count.to_s.reverse.scan(/\d{1,3}/).join(',').reverse} #{word}#{'s' unless count == 1}" if count.positive?
  end
end

Jekyll::Hooks.register :site, :post_read, priority: :low do |site|
  site.data["pulse"] = Pulse.build(site)
end
