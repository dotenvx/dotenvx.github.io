---
seo_title: "Dotenvx · Encrypt your .env files"
title: "Dotenvx · Secure Dotenv–from the creator of dotenv"
social_title: "Dotenvx · Secure Dotenv–from the creator of dotenv"
description: "Encrypt .env files, commit them safely, and load environment variables in any language or framework with Dotenvx, from the creator of dotenv."
main_layout: single
code_highlighting: true
---

> Secure Dotenv–from the creator of [dotenv](https://github.com/motdotla/dotenv){: .design-link}

<p><img class="main-image" src="{{ '/home.png' | relative_url }}?v2" alt="dotenv. secured." width="768" height="307"></p>

[Install]({{ '/docs/install/' | relative_url }}){: data-umami-event="Homepage Install button"} • [Quickstart]({{ '/docs/quickstart/' | relative_url }}){: data-umami-event="Homepage Quickstart button"}

[![downloads](https://img.shields.io/npm/dw/@dotenvx/dotenvx)](https://www.npmjs.com/package/@dotenvx/dotenvx)

---

## Usage

```console
$ dotenvx encrypt
◈ encrypted .env (039 D06) — private key stored in Keychain
$ git commit -am "encrypted .env"
$ dotenvx run -- yourapp
⟐ injected env (2) from .env (039 D06) — private key stored in Keychain
```
{: copy="dotenvx encrypt
git commit -am \"encrypted .env\"
dotenvx run -- yourapp"}

---

## Products

<style>.main .v2-prices :is(th, td):last-child { text-align: right; }</style>

<table class="main-data-table v2-prices">
  <tbody>
    <tr><th scope="row">Dotenvx Backup</th><td>$1/mo</td></tr>
    <tr><th scope="row">Dotenvx Custom</th><td>$10/once</td></tr>
    <tr><th scope="row">Dotenvx Armor ⛨</th><td>$100/mo</td></tr>
  </tbody>
</table>

---

## Craftsmanship

**Specs**  
9.48 MB · 5.4 ms cold start · AES-256-GCM · post-quantum ready

**Security**  
A leaked repo isn't a leaked secret. Encrypted .env cuts secret-leak exposure by [99.5%]({{ '/whitepaper.pdf' | relative_url }}#page=13){: target="_blank" rel="noopener"}.

**Principles**  
From the creator of dotenv. Secrets are the glue of everything you build, so they should ship with your code, not sit in your critical path.

[Install]({{ '/docs/install/' | relative_url }}){: data-umami-event="Homepage bottom Install button"}
