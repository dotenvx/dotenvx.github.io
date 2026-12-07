---
seo_title: "Dotenvx · Encrypt your .env files"
title: "Dotenvx · The secure dotenv–from the creator of dotenv"
social_title: "Dotenvx · The secure dotenv–from the creator of dotenv"
description: "Encrypt .env files, commit them safely, and load environment variables in any language or framework with Dotenvx, from the creator of dotenv."
main_layout: columns
---


{% capture home_intro %}
The secure dotenv–from the creator of [dotenv](https://github.com/motdotla/dotenv){: .design-link}
{% endcapture %}


{% capture home_usage_section %}
{% capture home_section_content %}

### Encrypt
{: #encrypt}

{% assign cli = site.data.install_methods | where: 'name', 'CLI' | first %}
```console
$ {{ cli.command }}
```
{: copy="{{ cli.command }}"}

```cli
$ dotenvx encrypt
◈ encrypted .env (039 D06) — private key stored in Keychain
```
{: label="Encrypt your .env file" copy="dotenvx encrypt"}

Your .env values become ciphertext. The private key that unlocks them goes in your OS keyring: Keychain on macOS, Credential Manager on Windows, or Secret Service on Linux. Where no keyring is available, such as in CI, it goes in .env.keys instead.
{: .design-paragraph}

### Commit
{: #commit}

```cli
$ git add .env
$ git commit -m "encrypt .env"
```
{: label="Commit your encrypted .env file" copy='git add .env
git commit -m "encrypt .env"'}

Your encrypted .env travels with your code. The private key stays in your keyring, outside Git, so the secrets and the key that unlocks them stay separate.
{: .design-paragraph}

### Ship
{: #ship}

```cli
$ dotenvx run -- node index.js
⟐ injected env (2) from .env (039 D06) — private key stored in Keychain
```
{: label="Run your deployed app" copy="dotenvx run -- node index.js"}

Locally, the key is read from your keyring. Dotenvx decrypts your secrets and injects them into your app at runtime.
{: .design-paragraph}

In production, set `DOTENV_PRIVATE_KEY` in your host’s environment settings. Your encrypted .env ships with your code; the key stays outside Git.
{: .design-paragraph}

For CI, Docker, and more, see the [quick start guide]({{ '/docs/quickstart/' | relative_url }}).
{: .design-paragraph}


{% endcapture %}
{% include components/home-section.html title="Usage" id="home-commands-plain-title" content=home_section_content class="home-commands-plain" %}

{% endcapture %}


<div class="main-section-columns main-section-columns--home" markdown="block">

<div markdown="block">

> {{ home_intro | strip }}

Encrypted .env files in Git, keys you hold, in any language.
{: .main-meta}


<p><img class="main-image" src="{{ '/home.png' | relative_url }}" alt="A man holding a drink served in a pineapple" width="768" height="307"></p>

[Install]({{ '/docs/install/' | relative_url }}){: data-umami-event="Homepage Install button"} • [Quickstart]({{ '/docs/quickstart/' | relative_url }}){: data-umami-event="Homepage Quickstart button"}

[20 million](https://www.npmjs.com/package/@dotenvx/dotenvx) weekly installs.
{: .main-meta}

## Used By

- [Google](https://github.com/search?q=dotenvx+org%3Agoogle&type=code)
- [NASA](https://github.com/search?q=repo%3Anasa%2Fearthdata-search+dotenvx&type=code)
- [AWS](https://docs.amplify.aws/nextjs/deploy-and-host/amplify-hosting/secrets-and-vars/#local-environment-2)
- [CrowdStrike](https://github.com/search?q=org%3ACrowdStrike+dotenvx&type=code)

{{ home_usage_section | strip }}


</div>

<div markdown="block" id="what-if-your-repo-is-breached">

## <span id="dual-breach-required">A leaked repo isn’t a leaked secret.</span>
{: #leaked-repo}

Dual-breach required. End-to-end encrypted–with private keys you hold.
{: .main-meta}

Someone who gets your repo gets ciphertext. Decrypting .env values at rest requires both the encrypted file and its matching private key.
{: .design-paragraph}

Dotenvx lets you keep the file in Git and the key in a separate store. An attacker who gains access to either store alone gets only one of the two.
{: .design-paragraph}

In the whitepaper’s illustrative model, separating the encrypted .env file from its private key lowers the annual chance of exposing stored secrets from 1% to 0.005%, a 99.5% reduction, assuming the two breaches are independent. [See the calculation on page 13]({{ '/whitepaper.pdf' | relative_url }}#page=13){: target="_blank" rel="noopener"}.
{: .design-paragraph}

<p><a href="{{ '/whitepaper.pdf' | relative_url }}#page=13" target="_blank" rel="noopener"><img class="main-image" src="{{ '/whitepaper.png' | relative_url }}" alt="Whitepaper page comparing hypothetical secret exposure risk over time for traditional secrets managers and Dotenvx" width="1188" height="1322"></a></p>

## <span id="why-this-design">Design Principles</span>
{: #design-principles}

Dotenvx is built from three proven primitives: Git, .env, and secp256k1. Git distributes your secrets with your code, .env defines how apps consume them, and encryption keeps their values unreadable until a separately held key unlocks them at runtime.
{: .design-paragraph}

[Read the design principles]({{ '/about/' | relative_url }}#design-principles).
{: .design-paragraph}

{% assign john = site.data.practitioners.john-zila %}
{% capture john_quote %}"{{ john.quote }}"{% endcapture %}
{% include components/design-quote.html
  text=john_quote
  author=john.name
  author_url="https://www.linkedin.com/in/jzila/"
  organization="Previous Head of DevSecOps at Zoom"
%}

</div>

<div markdown="block">

## <span id="security-controls"><span id="agent-controls">Your secrets tooling, built to fit.</span></span>
{: #tooling}

Choose where keys live, what the binary can do, and what agents can see. No central service required.
{: .main-meta}

{% include v3-requirement.md %}

<style>.main .home-tooling td code { white-space: nowrap; }</style>

<table class="main-data-table home-tooling">
  <thead><tr><th scope="col">Need</th><th scope="col">How</th></tr></thead>
  <tbody>
    <tr><th scope="row"><a href="{{ '/docs/custody/' | relative_url }}">Key custody</a></th><td>OS keyring by default, or <a href="{{ '/docs/custody/env-keys/' | relative_url }}">.env.keys</a>, <a href="{{ '/docs/custody/1password/' | relative_url }}">1Password</a>, <a href="{{ '/docs/custody/bitwarden/' | relative_url }}">Bitwarden</a>, or <a href="{{ '/armor/' | relative_url }}">Armor</a>. <code>--custody</code></td></tr>
    <tr><th scope="row"><a href="{{ '/docs/install/' | relative_url }}#customize-dotenvx">Custom builds</a></th><td>Strip telemetry entirely, or omit get and decrypt from production builds. <code>install --remove</code></td></tr>
    <tr><th scope="row"><a href="{{ '/docs/dotenv-toml/' | relative_url }}">Agent controls</a></th><td>Declare required variables, allowed values, and which values to redact. <code>Dotenv.toml</code></td></tr>
    <tr><th scope="row"><a href="{{ '/docs/cli/protect/' | relative_url }}">Commit protection</a></th><td>Stop unencrypted .env files from reaching Git or Docker builds. <code>protect</code></td></tr>
    <tr><th scope="row"><a href="{{ '/docs/encryption-formats/' | relative_url }}#mlkem768">Post-quantum keys</a></th><td>Experimental ML-KEM-768 encryption. <code>--algorithm mlkem768</code></td></tr>
    <tr><th scope="row"><a href="{{ '/docs/sdk/' | relative_url }}">SDKs</a></th><td>Load encrypted .env files directly in your language of choice.</td></tr>
  </tbody>
</table>

## <span id="who-holds-the-key"><span id="key-custody">Keys stay off laptops, and access ends when someone leaves.</span></span>
{: #keys-off-laptops}

Key custody with [Armor ⛨]({{ '/armor/' | relative_url }}).
{: .main-meta}

With [Armor]({{ '/armor/' | relative_url }}), private keys stay off your team’s devices. Teammates, agents, and workloads get permission to decrypt instead of a key file to pass around. Require approval before a protected key is released, and audit who requested it and when. When someone leaves, remove them from the team and their future key access ends.
{: .design-paragraph}

## Performance

{% assign specs = site.data.technical_specs %}
{% assign sdk_page = site.pages | where: 'url', '/docs/sdk/' | first %}
{% assign sdk_languages = sdk_page.sdk_languages | where_exp: 'language', 'language.slug != "nextjs"' %}

<table class="main-data-table home-tech-specs">
  <thead><tr><th scope="col">Spec</th><th scope="col">Value</th></tr></thead>
  <tbody>
    <tr><th scope="row">Binary size</th><td>{{ specs.binary_bytes | divided_by: 1000000.0 | round: 2 }} MB</td></tr>
    <tr><th scope="row">Cold start¹</th><td>{{ specs.cold_start_median_ms | round: 1 }} ms</td></tr>
    <tr><th scope="row">Warm start</th><td>{{ specs.warm_start_median_ms | round: 1 }} ms</td></tr>
    <tr><th scope="row">Load {{ specs.variables }} secrets</th><td>{{ specs.encrypted_run_median_ms | round: 1 }} ms</td></tr>
    <tr><th scope="row">SDK languages</th><td><a href="{{ '/docs/sdk/' | relative_url }}">{{ sdk_languages.size }}</a></td></tr>
    <tr><th scope="row">Cipher</th><td>AES-256-GCM</td></tr>
    <tr><th scope="row">Curve</th><td>secp256k1 · 256 bits</td></tr>
  </tbody>
</table>

{{ specs.release }} · {{ specs.platform }}
{: .main-table-note}

<details class="home-tech-specs-method" markdown="block">
<summary>Measurement details</summary>

{{ specs.os }}, {{ specs.cpu }}. Runner image: {{ specs.runner_image }} {{ specs.runner_image_version }}. Timings are reported medians; shared CI hardware and runner images can vary. Measured {{ specs.measured_at }} (UTC).

Cold and warm start measure `dotenvx --version`, from process launch through captured output and exit. Warm start and secret loading use {{ specs.runs }} runs after {{ specs.warmups }} warmups each, alternating execution order.

¹Cold start uses {{ specs.cold_runs }} runs with no warmups. Only the test executable’s filesystem pages are evicted with POSIX_FADV_DONTNEED; mincore verifies zero resident pages before every run. Cache preparation is outside timing. Shared libraries, OS, and storage caches remain warm: this is binary-cache cold, not a cold boot.

Load {{ specs.variables }} secrets uses {{ specs.variables }} generated variables with {{ specs.value_bytes }}-byte values, v3 encryption, and local .env.keys. Telemetry, remote custody, and logging are disabled. The timing includes CLI startup, local decryption, environment injection, and launching /usr/bin/true. Encryption and verification of every decrypted value happen outside timing; Python is the harness, not the timed child command.

Binary size is the uncompressed executable; MB = 1,000,000 bytes. SHA-256: `{{ specs.binary_sha256 }}`. The source run’s `{{ specs.artifact }}` artifact contains the summary, machine metadata, raw samples, and cold-cache checks.

[Source run]({{ specs.source_url }}) · [Benchmark script]({{ specs.benchmark_url }}) · [CLI binary]({{ specs.download_url }}) · [Encryption format]({{ '/docs/encrypted-env-file/' | relative_url }})

</details>

</div>

</div>
