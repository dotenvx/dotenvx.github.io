# frozen_string_literal: true

module SearchAliases
  def search_aliases(page, index_aliases)
    redirect_slugs = Array(page['redirect_from']).map { |url| url.split('/').last }
    aliases = Array(page['search_aliases']) + Array(index_aliases) + redirect_slugs
    aliases.map { |name| name.to_s.strip.downcase }.reject(&:empty?).uniq
  end
end

Liquid::Template.register_filter(SearchAliases)
