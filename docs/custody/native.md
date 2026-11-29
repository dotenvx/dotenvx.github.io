---
main_layout: single
doc_type: custody
title: Native
description: Keep your private key in your operating system’s secret store.
permalink: /docs/custody/native/
eyebrow: Custody
eyebrow_href: /docs/custody/
mark: Native
---

## Install

Add Native to your Dotenvx installation.

```console
$ dotenvx install --add native
```
{: copy="dotenvx install --add native"}

## Secret store

Dotenvx uses your operating system’s secret store, under your user account.

### macOS Keychain
{: #keychain}

On macOS, Dotenvx keeps the private key in macOS Keychain, under your user account.

### Windows Credential Manager
{: #credential-manager}

On Windows, Dotenvx keeps the private key in Windows Credential Manager, under your user account.

### Linux Secret Service
{: #secret-service}

On Linux, Dotenvx keeps the private key in your Linux secret store. You need `secret-tool` and an available Secret Service on your desktop session.

## Encrypt
{: #store}

Start with an [encrypted .env and .env.keys](/docs/custody/classic/), then move the private key into your operating system’s secret store.

```console
$ dotenvx native up
```
{: copy="dotenvx native up"}

Dotenvx verifies the stored key before removing it from `.env.keys`. Your `.env` stays encrypted.

For `.env.production`, add `-f .env.production`.

## Run

When you run your app, Dotenvx reads the private key from your operating system’s secret store and loads your decrypted environment variables.

```console
$ dotenvx run -- node index.js
```
{: copy="dotenvx run -- node index.js"}

Run under the same user account, with access to the secret store. Replace node index.js with your app’s start command.

That’s it! Your app now loads encrypted secrets with the private key stored in your operating system’s secret store.

---

## Native Commands

{% assign custody_cli_page = site.pages | where: 'url', '/docs/cli/native/' | first %}
<ul>
{% for command in custody_cli_page.options %}
<li><a href="{{ command.href | relative_url }}">{{ command.title }}</a></li>
{% endfor %}
</ul>
