---
main_layout: single
doc_type: custody
title: Bitwarden
description: Keep your private keys in Bitwarden.
permalink: "/docs/custody/bitwarden/"
eyebrow: Custody
eyebrow_href: "/docs/custody/"
mark: Bitwarden
---

## Install

Add Bitwarden to your Dotenvx installation.

```console
$ dotenvx install --add bitwarden
```
{: copy="dotenvx install --add bitwarden"}

Install the [Bitwarden CLI](https://bitwarden.com/help/cli/) (`bw`).

## Login
{: #log-in}

Log in to your Bitwarden account.

```console
$ bw login
```
{: copy="bw login"}

Sign in on each machine that needs access.

## Encrypt
{: #store}

Start with an [encrypted .env and .env.keys](/docs/custody/classic/), then move the private key into Bitwarden.

```console
$ dotenvx bitwarden up
```
{: copy="dotenvx bitwarden up"}

Dotenvx prompts to unlock your vault if needed. It creates a personal vault item, verifies it, and removes the key from `.env.keys`. A reference to the item stays in your local Dotenvx settings.

For `.env.production`, add `-f .env.production`.

## Run

When you run your app, Dotenvx reads the private key through `bw` and loads your decrypted environment variables.

```console
$ dotenvx run -- node index.js
```
{: copy="dotenvx run -- node index.js"}

For noninteractive use, provide an unlocked `BW_SESSION`. Replace node index.js with your app’s start command.

That’s it! Your app now loads encrypted secrets with the private key stored in Bitwarden.

---

## Bitwarden Commands

{% assign custody_cli_page = site.pages | where: 'url', '/docs/cli/bitwarden/' | first %}
<ul>
{% for command in custody_cli_page.options %}
<li><a href="{{ command.href | relative_url }}">{{ command.title }}</a></li>
{% endfor %}
</ul>
