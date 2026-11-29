---
main_layout: single
doc_type: custody
title: Native
main_title: Native Custody
main_heading_id: native
description: Keep your private key in your operating system’s secret store.
permalink: /docs/custody/native/
eyebrow: Custody
eyebrow_href: /docs/custody/
mark: Native
---

## Install

Add Native to your Dotenvx installation.

{% include v3-requirement.md %}

```console
$ dotenvx install --add native
```
{: copy="dotenvx install --add native"}

Sign in to Dotenvx to add this feature.

<span id="secret-store"></span><span id="keychain"></span><span id="credential-manager"></span><span id="secret-service"></span>Dotenvx uses macOS Keychain, Windows Credential Manager, or Linux Secret Service under your user account. Linux requires `secret-tool` and an available Secret Service in your desktop session.

## Encrypt
{: #store}

From the project directory containing your .env file, encrypt and choose **more**, then **Native** when prompted.

```console
$ dotenvx encrypt
```
{: copy="dotenvx encrypt"}

Dotenvx encrypts your .env file and stores the private key in your operating system’s secret store. Commit the encrypted .env file with your code.

For .env.production, add `-f .env.production`.

Already using .env.keys? Follow the [Native migration guide](/docs/cli/native/up/) to move your existing private key instead.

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
