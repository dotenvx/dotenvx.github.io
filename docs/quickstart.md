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
$ dotenvx encrypt
```
{: copy="dotenvx encrypt"}

## Encrypt

Create a .env file in your project root.

```dotenv
# .env
HELLO="Secret"
```
{: copy='HELLO="Secret"'}

```console
$ dotenvx encrypt
◈ encrypted .env (039 D06) via .env.keys ⛉
```
{: copy="dotenvx encrypt"}

(When prompted, choose *Classic (.env.keys)*.)

Your .env values become ciphertext. The private key that unlocks them goes in .env.keys.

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

Keep .env.keys private and backed up. It holds the key you need to decrypt your secrets. Share the key manually with your team or use [Armor](/armor/) or [other custody options](/docs/custody/).

## Ship

Create index.js:

{% capture quickstart_js %}console.log(`Hello ${process.env.HELLO}`){% endcapture %}
{% capture quickstart_file %}// index.js
{{ quickstart_js }}{% endcapture %}
{% include components/design-codeblock.html language="javascript" value=quickstart_file copy_text=quickstart_js %}

Run your app with Dotenvx:

```console
$ dotenvx run -- node index.js
⟐ injected env (2) from .env (039 D06) via .env.keys ⛉
Hello Secret
```
{: copy="dotenvx run -- node index.js"}

Dotenvx reads the key from .env.keys, decrypts your values, and injects them into your app at runtime. Replace node index.js with your own app’s command.

That’s it! You’ve encrypted your secrets and loaded them into your app with Dotenvx.

---

## Manage Other Environments
{: #production .quickstart-production}

<span id="what-about-production"></span>

The same workflow works in CI and production. Create a separate .env.production.

```dotenv
# .env.production
HELLO="production"
```
{: copy='HELLO="production"'}

```console
$ dotenvx encrypt -f .env.production
◈ encrypted .env.production (03A 61D) via .env.keys ⛉
```
{: copy="dotenvx encrypt -f .env.production"}

Choose *Classic (.env.keys)* again. Dotenvx adds a separate production key to .env.keys.

```dotenv
# .env.keys
DOTENV_PRIVATE_KEY="<development-private-key>"
DOTENV_PRIVATE_KEY_PRODUCTION="<production-private-key>"
```
{: .filename-comment}

Copy the value named DOTENV_PRIVATE_KEY_PRODUCTION into an environment variable with that same name in your deployment settings.

Commit the encrypted production file:

```console
$ git add -f .env.production
$ git commit -m "encrypt .env.production"
```
{: copy="git add -f .env.production
git commit -m \"encrypt .env.production\""}

Run your deployed app with:

```console
$ dotenvx run -f .env.production -- node index.js
⟐ injected env (2) from .env.production (03A 61D) via .env.keys ⛉
Hello production
```
{: copy="dotenvx run -f .env.production -- node index.js"}

Your encrypted file travels with your code. The production key stays in your deployment environment.

That’s it! Your app now loads encrypted secrets in production, with the private key stored in your deployment environment.

---

Next:

[Custody]({{ '/docs/custody/' | relative_url }}) • [Advanced]({{ '/docs/advanced/' | relative_url }})
