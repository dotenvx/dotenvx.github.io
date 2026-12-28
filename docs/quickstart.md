---
title: Quickstart
description: Encrypt your first .env file
permalink: /docs/quickstart/
markdown_url: /docs/quickstart.md
agent_prompt: Set up Dotenvx in my project for me.
main_layout: single
code_highlighting: true
redirect_from:
  - /docs/quickstarts
  - /docs/quickstarts/
  - /docs/quickstart/environments
  - /docs/quickstart/environments/
  - /docs/quickstarts/environments
  - /docs/quickstarts/environments/
  - /docs/quickstart/encryption
  - /docs/quickstart/encryption/
  - /docs/quickstart/run
  - /docs/quickstart/run/
  - /docs/quickstarts/run
  - /docs/quickstarts/run/
  - /docs/quickstarts/encryption
  - /docs/quickstarts/encryption/
hero_include: "components/logo.html"
hero_class: "docs-dotenvx-logo"
secrets_artifact: true
---

> {{ page.description }}

```console
$ dx encrypt
```
{: copy="dx encrypt"}

## Encrypt

Create a .env file in your project root.

```dotenv
# .env
HELLO="Secret"
```
{: copy='HELLO="Secret"'}

```console
$ dx encrypt
◈ encrypted .env (039 D06) — private key stored in Keychain
```
{: copy="dx encrypt"}

Your .env values become ciphertext. The private key that unlocks them goes in your OS keyring: Keychain on macOS, Credential Manager on Windows, or Secret Service on Linux. Where no keyring is available, such as in CI, it goes in a .env.keys file instead. To always use .env.keys, run `dx encrypt --custody env-keys`.

## Commit

Add these lines to your .gitignore:

```gitignore
# .gitignore
.env.keys
!.env
```
{: .filename-comment copy=".env.keys
!.env"}

Then commit the encrypted .env with your code.

```console
$ git add -f .env
$ git add .gitignore
$ git commit -m "encrypt .env"
```
{: copy="git add -f .env
git add .gitignore
git commit -m \"encrypt .env\""}

Keep your private key backed up. You need it to decrypt your secrets. Share the key manually with your team or use [Armor](/armor/) or [other custody options](/docs/custody/).

## Ship

Create index.js:

{% capture quickstart_js %}console.log(`Hello ${process.env.HELLO}`){% endcapture %}
{% capture quickstart_file %}// index.js
{{ quickstart_js }}{% endcapture %}
{% include components/design-codeblock.html language="javascript" value=quickstart_file copy_text=quickstart_js %}

Run your app with Dotenvx:

```console
$ dx run -- node index.js
⟐ injected env (2) from .env (039 D06) — private key stored in Keychain
Hello Secret
```
{: copy="dx run -- node index.js"}

Dotenvx reads the key from your keyring, decrypts your values, and injects them into your app at runtime. Replace node index.js with your own app’s command.

That’s it! You’ve encrypted your secrets and loaded them into your app with Dotenvx.

---

## Multiple Environments
{: #production .quickstart-production}

<span id="what-about-production"></span>

The same workflow works in CI and production. Create a separate .env.production.

```dotenv
# .env.production
HELLO="production"
```
{: copy='HELLO="production"'}

```console
$ dx encrypt -f .env.production
◈ encrypted .env.production (03A 61D) — private key stored in Keychain
```
{: copy="dx encrypt -f .env.production"}

Dotenvx creates a separate production key. Print it:

```console
$ dx keypair DOTENV_PRIVATE_KEY_PRODUCTION -f .env.production
DOTENV-PRIVATE-KEY-3-SECP256K1-<production-private-key>
```
{: copy="dx keypair DOTENV_PRIVATE_KEY_PRODUCTION -f .env.production"}

Copy that value into an environment variable named DOTENV_PRIVATE_KEY_PRODUCTION in your deployment settings.

Commit the encrypted production file:

```console
$ git add -f .env.production
$ git commit -m "encrypt .env.production"
```
{: copy="git add -f .env.production
git commit -m \"encrypt .env.production\""}

Run your deployed app with:

```console
$ dx run -f .env.production -- node index.js
⟐ injected env (2) from .env.production (03A 61D) — private key provided by environment
Hello production
```
{: copy="dx run -f .env.production -- node index.js"}

Your encrypted file travels with your code. The production key stays in your deployment environment.

That’s it! Your app now loads encrypted secrets in production, with the private key stored in your deployment environment.
