---
main_layout: single
doc_type: custody
title: Bitwarden
main_title: Bitwarden Custody
main_heading_id: bitwarden
description: Keep your private keys in Bitwarden.
permalink: "/docs/custody/bitwarden/"
eyebrow: Custody
eyebrow_href: "/docs/custody/"
mark: Bitwarden
---

## Install

Add Bitwarden to your Dotenvx installation.

{% include v3-requirement.md %}

```console
$ dx custom --add bitwarden
```
{: copy="dx custom --add bitwarden"}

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

From the project directory containing your .env file, encrypt with `--custody bitwarden`.

```console
$ dx encrypt --custody bitwarden
```
{: copy="dx encrypt --custody bitwarden"}

Dotenvx prompts to unlock your vault if needed, encrypts your .env file, and stores the private key in Bitwarden. Commit the encrypted .env file with your code.

For .env.production, add `-f .env.production`.

Already using .env.keys? Follow the [Bitwarden migration guide](/docs/cli/bitwarden/#up) to move your existing private key instead.

## Run

When you run your app, Dotenvx reads the private key through `bw` and loads your decrypted environment variables.

```console
$ dx run -- node index.js
```
{: copy="dx run -- node index.js"}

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
