# Sets site.data.latest_release to the newest Dotenvx version on npm,
# release candidates included. Falls back to FALLBACK when npm can't be reached.
require "json"
require "net/http"

module LatestRelease
  FALLBACK = "3.0.0-rc14"
  TAGS_URL = URI("https://registry.npmjs.org/-/package/@dotenvx/dotenvx/dist-tags")

  def self.version
    response = Net::HTTP.start(TAGS_URL.host, TAGS_URL.port, :ENV, use_ssl: true, open_timeout: 5, read_timeout: 5) do |http|
      http.get(TAGS_URL.request_uri)
    end
    response.value
    versions = JSON.parse(response.body).values_at("latest", "next").compact
    versions.grep(/\A\d+\.\d+\.\d+(-[0-9A-Za-z.]+)?\z/).max_by { |v| Gem::Version.new(v) } || FALLBACK
  rescue StandardError => e
    Jekyll.logger.warn "Latest release:", "using #{FALLBACK} (#{e.message})"
    FALLBACK
  end
end

Jekyll::Hooks.register :site, :post_read do |site|
  site.data["latest_release"] = (@latest_release ||= LatestRelease.version)
end
