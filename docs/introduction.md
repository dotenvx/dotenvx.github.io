---
description: "Learn how to install Dotenvx, encrypt .env files, and load secrets at runtime. Explore quickstarts, CLI commands, SDKs, and deployment guides."
title: Docs
permalink: /docs/
redirect_from:
  - /docs/introduction
  - /docs/introduction/
  - /docs/package-managers
  - /docs/package-managers/
  - /docs/process-managers
  - /docs/process-managers/
---

<div class="main-section-columns" markdown="block">

<div markdown="block">

<p><img class="main-image" src="{{ '/docs.png' | relative_url }}" alt="Dotenvx whitepaper on reducing secrets risk with cryptographic separation" width="768" height="307"></p>

- [Install]({{ '/docs/install/' | relative_url }})
- [Quickstart]({{ '/docs/quickstart/' | relative_url }})
- [Custody]({{ '/docs/custody/' | relative_url }})
- [Agents]({{ '/docs/dotenv-toml/' | relative_url }})
- [Advanced]({{ '/docs/advanced/' | relative_url }})
- [CLI]({{ '/docs/cli/' | relative_url }})
- [Whitepaper]({{ '/whitepaper.pdf' | relative_url }})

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

## CLI

{% include components/docs-cli-root-groups.md heading='###' %}

</div>

<div markdown="block">

## Guides

{% assign guides_page = site.pages | where: 'url', '/docs/guides/' | first %}
<ul>
{% for section in guides_page.guide_sections %}
{% for guide in section.links %}
<li><a href="{{ guide.href | relative_url }}">{{ guide.label }}</a></li>
{% endfor %}
{% endfor %}
</ul>

</div>

<div markdown="block">

## Resources

<ul>
{% include components/docs-resource-items.html %}
</ul>

## Security

- [Whitepaper]({{ '/whitepaper.pdf' | relative_url }})
- [Trust Center]({{ '/trust/' | relative_url }})

</div>

</div>
