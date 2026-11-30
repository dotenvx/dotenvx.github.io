---
title: Advanced
description: Advanced usage and commands for dotenvx
permalink: /docs/advanced/

---

> {{ page.description }}

## SDKs

{% assign sdk_page = site.pages | where: 'url', '/docs/sdk/' | first %}
{% include main-sdk-list.md languages=sdk_page.sdk_languages %}

## Custody

{% assign custody_page = site.pages | where: 'url', '/docs/custody/' | first %}
{% for option in custody_page.options -%}
- [{{ option.title }}]({{ option.href }})
{% endfor %}

## Agents

- [Dotenv.toml](/docs/dotenv-toml/)

## Guides

{% assign guides_page = site.pages | where: 'url', '/docs/guides/' | first %}
{% include main-guide-list.md sections=guides_page.guide_sections %}

{% include components/docs-cli-commands.html main=true section_links=true nested=true %}

## Resources

<ul>
{% include components/docs-resource-items.html %}
</ul>
