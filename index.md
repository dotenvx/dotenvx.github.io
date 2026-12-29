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

[Install]({{ '/docs/install/' | relative_url }}){: data-umami-event="Homepage Install button"} • [Quickstart]({{ '/docs/quickstart/' | relative_url }}){: data-umami-event="Homepage Quickstart button"} • <span class="main-pill">Free</span>

For individuals, software teams, and enterprises.

[![downloads](https://img.shields.io/npm/dw/@dotenvx/dotenvx)](https://www.npmjs.com/package/@dotenvx/dotenvx)

{% if site.data.pulse.line %}<a href="{{ '/pulse/' | relative_url }}" aria-label="Pulse" data-umami-event="Homepage Pulse wave"><svg class="main-pulse" viewBox="0 0 210 22" width="210" height="22" aria-hidden="true"><path d="{{ site.data.pulse.line }}" fill="none" stroke="currentColor" stroke-width="1.5"/></svg></a>&nbsp; {% else %}Latest: {% endif %}[{{ site.data.latest_release }}]({{ '/pulse/' | relative_url }}){: data-umami-event="Homepage Latest link"}{% if site.data.pulse.latest_date %}, {{ site.data.pulse.latest_date | date: "%b&nbsp;%-d" }}{% endif %}

---

## Usage

```console
$ dx encrypt
$ git commit -am "encrypted .env"
$ dx run -- yourapp
```
{: copy="dx encrypt
git commit -am \"encrypted .env\"
dx run -- yourapp"}

---

## Craftsmanship

**Specs**  
9.48 MB · 5.4 ms cold start · secp256k1 (Bitcoin's curve) + AES-256-GCM · ML-KEM-768 post-quantum ready

**Security**  
A leaked repo isn't a leaked secret. Encrypted .env cuts secret-leak exposure by [99.5%]({{ '/whitepaper.pdf' | relative_url }}#page=13){: target="_blank" rel="noopener"}.

**Principles**  
From the creator of dotenv. Secrets are the glue of everything you build, so they should ship with your code, not sit in your critical path.

---

## Screenshots

<p><a href="{{ '/assets/img/screenshots/home/dx.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/home/dx.png' | relative_url }}" alt="The dx command in a terminal, listing every Dotenvx command: run, get, set, encrypt, armor, backup, custom and more." width="2000" height="2848" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/home/encrypt.gif' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/home/encrypt.gif' | relative_url }}" alt="A plain .env file being encrypted: line by line, each secret scrambles and turns into ciphertext." width="1000" height="1424" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/home/editor.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/home/editor.png' | relative_url }}" alt="A project open in a text editor: an encrypted .env file on top and its Dotenv.toml below." width="2000" height="2848" loading="lazy"></a></p>
