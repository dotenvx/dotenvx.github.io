---
title: "Dotenvx · Secure Dotenv (v2 draft)"
main_title: "Dotenvx"
seo_title: "Dotenvx · Secure Dotenv (v2 draft)"
social_title: "Dotenvx · Secure Dotenv"
description: "Draft Dotenvx homepage: encrypt your .env, commit it, and run your app. Free and open source, with Backup, Custom, and Armor."
permalink: /v2/
main_layout: single
noindex: true
sitemap: false
search: false
---

> Secure Dotenv–from the creator of [dotenv](https://github.com/motdotla/dotenv){: .design-link}

<p><img class="main-image" src="{{ '/home.png' | relative_url }}?v2" alt="dotenv. secured." width="768" height="307"></p>

[![downloads](https://img.shields.io/npm/dw/@dotenvx/dotenvx)](https://www.npmjs.com/package/@dotenvx/dotenvx) [![license](https://img.shields.io/github/license/dotenvx/dotenvx)](https://github.com/dotenvx/dotenvx/blob/main/LICENSE)

[Install]({{ '/docs/install/' | relative_url }}){: data-umami-event="Homepage v2 Install button"} • [Quickstart]({{ '/docs/quickstart/' | relative_url }}){: data-umami-event="Homepage v2 Quickstart button"}

---

## Usage

```console
$ dotenvx encrypt
$ git commit -am "encrypted .env"
$ dotenvx run -- yourapp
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
From the creator of dotenv. Secrets are the glue of everything you build, so the tooling should be yours, not a vault you rent.

[Install]({{ '/docs/install/' | relative_url }}){: data-umami-event="Homepage v2 bottom Install button"}
