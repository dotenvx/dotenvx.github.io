# Sets site.data.latest_release to the newest Dotenvx version on npm, release candidates included,
# and site.data.latest_release_date to the day it came out. Falls back to FALLBACK, without a day,
# when npm can't be reached.
require "json"
require "net/http"
require "time"
require "tzinfo"

module LatestRelease
  FALLBACK = "3.0.0-rc15"
  PACKAGE_URL = URI("https://registry.npmjs.org/@dotenvx/dotenvx")
  ZONE = TZInfo::Timezone.get("America/Los_Angeles")

  def self.find
    response = Net::HTTP.start(PACKAGE_URL.host, PACKAGE_URL.port, :ENV, use_ssl: true, open_timeout: 5, read_timeout: 10) do |http|
      http.get(PACKAGE_URL.request_uri)
    end
    response.value
    package = JSON.parse(response.body)
    versions = package.fetch("dist-tags").values_at("latest", "next").compact
    version = versions.grep(/\A\d+\.\d+\.\d+(-[0-9A-Za-z.]+)?\z/).max_by { |v| Gem::Version.new(v) }
    return [FALLBACK, nil] unless version

    [version, ZONE.utc_to_local(Time.parse(package.fetch("time").fetch(version)).getutc).to_date]
  rescue StandardError => e
    Jekyll.logger.warn "Latest release:", "using #{FALLBACK} (#{e.message})"
    [FALLBACK, nil]
  end
end

Jekyll::Hooks.register :site, :post_read do |site|
  site.data["latest_release"], site.data["latest_release_date"] = (@latest_release ||= LatestRelease.find)
end
