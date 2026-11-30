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

- [Install]({{ '/docs/install/' | relative_url }})
- [Quickstart]({{ '/docs/quickstart/' | relative_url }})
- [Custody]({{ '/docs/custody/' | relative_url }})
- [Agents]({{ '/docs/dotenv-toml/' | relative_url }})
- [Advanced]({{ '/docs/advanced/' | relative_url }})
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

## CLI

{% assign primary_cli_commands = "run,get,set,del,encrypt,decrypt,keypair,install,armor,1password,bitwarden,native" | split: "," %}
<ul class="advanced-cli-commands">
{% for label in primary_cli_commands %}
{% assign command = site.data.advanced_cli | where: "label", label | first %}
{% if command %}
<li><a href="{{ command.href | relative_url }}">{{ command.label | escape }}</a></li>
{% endif %}
{% endfor %}
{% for command in site.data.advanced_cli %}
{% assign prefix = command.label | slice: 0, 2 %}
{% if command.label contains " " or prefix == "--" or primary_cli_commands contains command.label %}{% continue %}{% endif %}
<li><a href="{{ command.href | relative_url }}">{{ command.label | escape }}</a></li>
{% endfor %}
</ul>

[All commands]({{ '/docs/cli/' | relative_url }})

## Resources

<ul>
{% include components/docs-resource-items.html %}
</ul>

## Security

- [Whitepaper]({{ '/whitepaper.pdf' | relative_url }})
- [Trust Center]({{ '/trust/' | relative_url }})

</div>

</div>
