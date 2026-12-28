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

## Craftsmanship

**Specs**  
9.48 MB · 5.4 ms cold start · secp256k1 (Bitcoin's curve) + AES-256-GCM · ML-KEM-768 post-quantum ready

**Security**  
A leaked repo isn't a leaked secret. Encrypted .env cuts secret-leak exposure by [99.5%]({{ '/whitepaper.pdf' | relative_url }}#page=13){: target="_blank" rel="noopener"}.

**Principles**  
From the creator of dotenv. Secrets are the glue of everything you build, so they should ship with your code, not sit in your critical path.

---

## Screenshots

<p><a href="{{ '/assets/img/screenshots/home/1-commit-it.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/home/1-commit-it.png' | relative_url }}" alt="A plain .env, the same .env encrypted with Dotenvx, and the encrypted .env committed in a repo. Go ahead. Commit it." width="2400" height="1260" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/home/2-repo-file.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/home/2-repo-file.png' | relative_url }}" alt="An encrypted .env open in a GitHub repo, next to the rest of the code" width="2000" height="1168" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/home/3-claude-code.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/home/3-claude-code.png' | relative_url }}" alt="Claude Code reading an encrypted .env and starting the app with dotenvx run" width="2000" height="1252" loading="lazy"></a></p>
