---
title: Advanced
description: Advanced usage and commands for dotenvx
permalink: /docs/advanced/

---

{% capture advanced_toml_content %}

## Dotenv.toml

{% include v3-requirement.md %}

[Quickstart, guide, and specification →](/docs/dotenv-toml/)
{% endcapture %}


> {{ page.description }}

## SDKs

{% assign sdk_page = site.pages | where: 'url', '/docs/sdk/' | first %}
{% include main-sdk-list.md languages=sdk_page.sdk_languages %}

## Custody

{% assign custody_page = site.pages | where: 'url', '/docs/custody/' | first %}
{% for option in custody_page.options -%}
- [{{ option.title }}]({{ option.href }})
{% endfor %}

## Guides

{% assign guides_page = site.pages | where: 'url', '/docs/guides/' | first %}
{% include main-guide-list.md sections=guides_page.guide_sections %}

{{ advanced_toml_content }}

{% include components/docs-cli-commands.html main=true %}

## Resources

<ul>
{% include components/docs-resource-items.html %}
</ul>
