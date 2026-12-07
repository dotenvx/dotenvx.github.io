---
main_layout: single
doc_type: custody
title: ".env.keys"
main_title: .env.keys Custody
main_heading_id: env-keys
description: Keep your private keys in a local .env.keys file.
permalink: "/docs/custody/env-keys/"
redirect_from:
  - /docs/custody/classic
  - /docs/custody/classic/
eyebrow: Custody
eyebrow_href: "/docs/custody/"
mark: ".env.keys"
---

Keep the encrypted `.env` in your project. Keep the private key in `.env.keys`.

## Store

Encrypt your `.env` with `--custody env-keys`:

```console
$ dotenvx encrypt --custody env-keys
◈ encrypted .env (02F 50C) — private key stored in .env.keys
```
{: copy="dotenvx encrypt --custody env-keys"}

Dotenvx saves the private key in `.env.keys`, next to your encrypted `.env`. Without the flag, Dotenvx uses your [OS keyring](/docs/custody/keyring/) and falls back to `.env.keys` when no keyring is available, such as in CI.

Add `.env.keys` to `.gitignore`. Commit `.env`, but keep `.env.keys` private and backed up.

## Run

Dotenvx reads `.env.keys` automatically.

```console
$ dotenvx run -- node index.js
```
{: copy="dotenvx run -- node index.js"}

Replace `node index.js` with your app's command.

## Other environments

For `.env.production`, use:

```console
$ dotenvx encrypt -f .env.production --custody env-keys
$ dotenvx run -f .env.production -- node index.js
```
{: copy="dotenvx encrypt -f .env.production --custody env-keys
dotenvx run -f .env.production -- node index.js"}

The key is named `DOTENV_PRIVATE_KEY_PRODUCTION`. See the [file format](/docs/env-keys-file/) for more.
