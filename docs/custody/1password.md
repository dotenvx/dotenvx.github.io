---
main_layout: single
doc_type: custody
title: 1Password
main_title: 1Password Custody
main_heading_id: 1password
description: Keep your private keys in 1Password.
permalink: "/docs/custody/1password/"
eyebrow: Custody
eyebrow_href: "/docs/custody/"
mark: 1Password
---

## Install

Add 1Password to your Dotenvx installation.

{% include v3-requirement.md %}

```console
$ dotenvx install --add 1password
```
{: copy="dotenvx install --add 1password"}

Sign in to Dotenvx to add this feature.

Set up [1Password CLI](https://developer.1password.com/docs/cli/get-started/) (op version 2).

## Login
{: #log-in}

Sign in to 1Password CLI with an account that can create items in your vault. Follow the [1Password CLI setup guide](https://developer.1password.com/docs/cli/get-started/) for your sign-in method.

Sign in on each machine that needs access.

## Encrypt
{: #store}

From the project directory containing your .env file, encrypt and choose **more**, then **1Password** when prompted.

```console
$ dotenvx encrypt
```
{: copy="dotenvx encrypt"}

Dotenvx encrypts your .env file and stores the private key in 1Password. Commit the encrypted .env file with your code.

For .env.production, add `-f .env.production`.

Already using .env.keys? Follow the [1Password migration guide](/docs/cli/1password-up/) to move your existing private key instead.

## Run

When you run your app, Dotenvx reads the private key through the signed-in 1Password CLI and loads your decrypted environment variables.

```console
$ dotenvx run -- node index.js
```
{: copy="dotenvx run -- node index.js"}

Run from the same project directory. Replace node index.js with your app’s start command.

That’s it! Your app now loads encrypted secrets with the private key stored in 1Password.

---

## 1Password Commands

{% assign custody_cli_page = site.pages | where: 'url', '/docs/cli/1password/' | first %}
<ul>
{% for command in custody_cli_page.options %}
<li><a href="{{ command.href | relative_url }}">{{ command.title }}</a></li>
{% endfor %}
</ul>
