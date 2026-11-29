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

## Install

Add Armor to your Dotenvx installation.

{% include v3-requirement.md %}

```console
$ dotenvx install --add armor
```
{: copy="dotenvx install --add armor"}

## Login
{: #log-in}

Log in to your Armor account.

```console
$ dotenvx login
```
{: copy="dotenvx login"}

Sign in on each machine that needs access.

## Encrypt

Encrypt and choose Armor when prompted.

```console
$ dotenvx encrypt
? Choose private key custody
  ⛉ Classic (.env.keys)
❯ ⛨ Armor (Off-device keys)
  … more
```
{: .custody-prompt copy="dotenvx encrypt"}

## Run

When you run your app, Dotenvx gets the private key from Armor and loads your decrypted environment variables.

```console
$ dotenvx run -- node index.js
⟐ injected env (3) from .env (031 F20) via Armor ⛨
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
