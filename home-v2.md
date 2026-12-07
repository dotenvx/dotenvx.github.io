---
title: "Secure .env"
seo_title: "Dotenvx · Secure .env (homepage v2 draft)"
social_title: "Dotenvx · Secure .env"
description: "Draft single-column Dotenvx homepage: encrypt your .env, commit it, and ship it. Free and open source, with Armor for teams."
permalink: /home-v2/
main_layout: single
noindex: true
sitemap: false
search: false
---

> Encrypt your .env. Commit it. Ship it. From the creator of [dotenv](https://github.com/motdotla/dotenv){: .design-link}.

{% assign cli = site.data.install_methods | where: 'name', 'CLI' | first %}
```console
$ {{ cli.command }}
$ dotenvx encrypt
◈ encrypted .env (039 D06) — private key stored in Keychain
$ git add .env && git commit -m "encrypt .env"
$ dotenvx run -- node index.js
⟐ injected env (2) from .env (039 D06) — private key stored in Keychain
```
{: label="Install, encrypt, commit, and run" copy="{{ cli.command }}
dotenvx encrypt
git add .env && git commit -m \"encrypt .env\"
dotenvx run -- node index.js"}

Free, open source. [25 million](https://www.npmjs.com/package/@dotenvx/dotenvx) installs a week.
{: .main-meta}

[Install]({{ '/docs/install/' | relative_url }}){: data-umami-event="Homepage v2 Install button"} • [Quickstart]({{ '/docs/quickstart/' | relative_url }}){: data-umami-event="Homepage v2 Quickstart button"}

Your .env values become ciphertext and travel with your code in Git. The private key that unlocks them stays in your OS keyring, outside Git. Someone who gets your repo gets ciphertext, not secrets.
{: .design-paragraph}

## More

### Armor ⛨
{: #armor}

Heavy metal security for teams.
{: .main-meta}

Armor holds your team’s private keys, so nobody carries a key file around. Teammates, agents, and deploys get permission to decrypt instead. Unlimited secrets on every plan, and Armor never blocks your runtime.
{: .design-paragraph}

[Explore Armor]({{ '/armor/' | relative_url }}){: data-umami-event="Homepage v2 Armor link"} · [Pricing]({{ '/pricing/' | relative_url }})

### Key custody
{: #key-custody}

Keys live in your OS keyring by default: Keychain on macOS, Credential Manager on Windows, Secret Service on Linux. Or choose [.env.keys]({{ '/docs/custody/env-keys/' | relative_url }}), [1Password]({{ '/docs/custody/1password/' | relative_url }}), [Bitwarden]({{ '/docs/custody/bitwarden/' | relative_url }}), or [Armor]({{ '/armor/' | relative_url }}).
{: .design-paragraph}

### Commit protection
{: #commit-protection}

`dotenvx protect` stops unencrypted .env files from reaching Git or Docker builds. [Read more]({{ '/docs/cli/protect/' | relative_url }}).
{: .design-paragraph}

### Agent controls
{: #agent-controls}

Declare required variables, allowed values, and which values to redact in [Dotenv.toml]({{ '/docs/dotenv-toml/' | relative_url }}).
{: .design-paragraph}

### Every language
{: #sdks}

Load encrypted .env files directly with an [SDK]({{ '/docs/sdk/' | relative_url }}) for your language, or wrap any command with `dotenvx run`.
{: .design-paragraph}

## Craftsmanship

{% assign specs = site.data.technical_specs %}

Dotenvx is built from three proven primitives: Git, .env, and secp256k1. Git distributes your secrets with your code, .env defines how apps consume them, and encryption keeps them unreadable until a separately held key unlocks them at runtime.
{: .design-paragraph}

It ships as a single {{ specs.binary_bytes | divided_by: 1000000.0 | round: 1 }} MB binary that starts in {{ specs.cold_start_median_ms | round: 1 }} ms. Strip telemetry entirely, or remove get and decrypt from production builds, with [custom builds]({{ '/docs/install/' | relative_url }}#customize-dotenvx).
{: .design-paragraph}

<table class="main-data-table home-tech-specs">
  <thead><tr><th scope="col">Spec</th><th scope="col">Value</th></tr></thead>
  <tbody>
    <tr><th scope="row">Binary size</th><td>{{ specs.binary_bytes | divided_by: 1000000.0 | round: 2 }} MB</td></tr>
    <tr><th scope="row">Cold start</th><td>{{ specs.cold_start_median_ms | round: 1 }} ms</td></tr>
    <tr><th scope="row">Load {{ specs.variables }} secrets</th><td>{{ specs.encrypted_run_median_ms | round: 1 }} ms</td></tr>
    <tr><th scope="row">Cipher</th><td>AES-256-GCM</td></tr>
    <tr><th scope="row">Curve</th><td>secp256k1 · 256 bits</td></tr>
  </tbody>
</table>

{{ specs.release }} · {{ specs.platform }} · [Measurement details]({{ '/' | relative_url }}#performance)
{: .main-table-note}

{% assign john = site.data.practitioners.john-zila %}
{% capture john_quote %}"{{ john.quote }}"{% endcapture %}
{% include components/design-quote.html
  text=john_quote
  author=john.name
  author_url="https://www.linkedin.com/in/jzila/"
  organization="Previous Head of DevSecOps at Zoom"
%}

[Read the design principles]({{ '/about/' | relative_url }}#design-principles) · [Whitepaper]({{ '/whitepaper.pdf' | relative_url }}){: target="_blank" rel="noopener"}
