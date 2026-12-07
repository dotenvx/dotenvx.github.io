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

```console
$ dotenvx encrypt
$ git commit -am "encrypted .env"
$ dotenvx run -- yourapp
```
{: copy="dotenvx encrypt
git commit -am \"encrypted .env\"
dotenvx run -- yourapp"}

Free. Open source. 25M installs a week.  
[Install]({{ '/docs/install/' | relative_url }}){: data-umami-event="Homepage v2 Install button"}

---

## More

**Dotenvx Backup** · $1  
Lose your laptop, not your secrets. Your keys, backed up where only you can read them.  
`dotenvx backup`

**Dotenvx Custom**  
Take only what you need. Built from primitives, built into your software.  
`dotenvx custom --add 1password`

**Dotenvx Armor**  
Keys stay off laptops, and access ends when someone leaves. Heavy metal security for teams.  
`dotenvx armor up`

---

## Craftsmanship

**Specs**  
9.48 MB · 5.4 ms cold start · AES-256-GCM · post-quantum ready

**Security**  
A leaked repo isn't a leaked secret. Encrypted .env cuts secret-leak exposure by 99.5%.

**Principles**  
From the creator of dotenv. Secrets are the glue of everything you build, so the tooling should be yours, not a vault you rent.
