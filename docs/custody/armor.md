---
main_layout: single
doc_type: custody
title: Armor
main_title: Armor Custody
main_heading_id: armor-
description: Safeguard your private keys in Dotenvx Armor ⛨
permalink: "/docs/custody/armor/"
eyebrow: Custody
eyebrow_href: "/docs/custody/"
mark: Armor
---

{% include v3-requirement.md %}

Armor is included in every Dotenvx install.

## Login
{: #log-in}

Log in to your Armor account.

```console
$ dotenvx login
```
{: copy="dotenvx login"}

Sign in on each machine that needs access.

## Encrypt

Encrypt with `--custody armor`.

```console
$ dotenvx encrypt --custody armor
◈ encrypted .env (031 F20) — private key stored in Armor ⛨
```
{: copy="dotenvx encrypt --custody armor"}

Already using .env.keys? Run [dotenvx armor up](/docs/cli/armor/up/) to move an existing key instead.

## Run

When you run your app, Dotenvx gets the private key from Armor and loads your decrypted environment variables.

```console
$ dotenvx run -- node index.js
⟐ injected env (3) from .env (031 F20) — private key stored in Armor ⛨
```
{: copy="dotenvx run -- node index.js"}

That’s it! Your app now loads encrypted secrets with Armor managing access to the private key.

---

## Armor Commands

{% assign armor_cli_page = site.pages | where: 'url', '/docs/cli/armor/introduction/' | first %}
<ul>
{% for command in armor_cli_page.options %}
<li><a href="{{ command.href | relative_url }}">{{ command.title }}</a></li>
{% endfor %}
</ul>
