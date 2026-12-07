---
main_layout: single
doc_type: custody
title: Keyring
main_title: Keyring Custody
main_heading_id: keyring
description: Keep your private keys in your operating system secret store.
permalink: /docs/custody/keyring/
redirect_from:
  - /docs/custody/native
  - /docs/custody/native/
eyebrow: Custody
eyebrow_href: /docs/custody/
mark: Keyring
---

{% include v3-requirement.md %}

<span id="secret-store"></span><span id="keychain"></span><span id="credential-manager"></span><span id="secret-service"></span>Dotenvx stores new private keys in macOS Keychain, Windows Credential Manager, or Linux Secret Service under your user account. Keyring is the default, so there is nothing to install. Linux requires `secret-tool` and an available Secret Service in your desktop session.

## Encrypt
{: #store}

From the project directory containing your .env file, encrypt it.

```console
$ dotenvx encrypt
◈ encrypted .env (02F 50C) — private key stored in Keychain
```
{: copy="dotenvx encrypt"}

Dotenvx encrypts your .env file and stores the private key in your operating system’s secret store. Commit the encrypted .env file with your code.

For .env.production, add `-f .env.production`.

When no keyring is available, including in CI (any nonempty `CI` variable), Dotenvx stores the key in [.env.keys](/docs/custody/env-keys/) instead. Pass `--custody keyring` to require the keyring, or set `DOTENVX_NO_KEYRING=true` to turn it off.

Already using .env.keys? Run [dotenvx keyring up](/docs/cli/keyring/up/) to move your existing private key instead.

## Run

When you run your app, Dotenvx reads the private key from your operating system’s secret store and loads your decrypted environment variables.

```console
$ dotenvx run -- node index.js
⟐ injected env (1) from .env (02F 50C) — private key stored in Keychain
```
{: copy="dotenvx run -- node index.js"}

Run under the same user account, with access to the secret store. Replace node index.js with your app’s start command.

To print the private key, for example to add it to a deployment environment, use [dotenvx keypair](/docs/cli/keypair/):

```console
$ dotenvx keypair DOTENV_PRIVATE_KEY
```
{: copy="dotenvx keypair DOTENV_PRIVATE_KEY"}

That’s it! Your app now loads encrypted secrets with the private key stored in your operating system’s secret store.

---

## Keyring Commands

{% assign custody_cli_page = site.pages | where: 'url', '/docs/cli/keyring/' | first %}
<ul>
{% for command in custody_cli_page.options %}
<li><a href="{{ command.href | relative_url }}">{{ command.title }}</a></li>
{% endfor %}
</ul>
