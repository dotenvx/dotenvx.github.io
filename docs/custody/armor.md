---
main_layout: single
doc_type: custody
title: Armor
description: Safeguard your private keys in Dotenvx Armor ⛨
permalink: "/docs/custody/armor/"
eyebrow: Custody
eyebrow_href: "/docs/custody/"
mark: Armor
---

## Install

Add Armor to your Dotenvx installation.

```console
$ dotenvx install --add armor
```
{: copy="dotenvx install --add armor"}

Keep your encrypted `.env` in your project. Let Armor manage access to its private key.

## Login
{: #log-in}

Log in to your Armor account.

```console
$ dotenvx login
```
{: copy="dotenvx login"}

Sign in on each machine that needs access.

## Encrypt

Choose Armor when prompted.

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

## Team access

Invite a teammate to your Armor team using their email address.

```console
$ dotenvx armor invite --email person@example.com
```
{: copy="dotenvx armor invite --email person@example.com"}

## Move back

Move the private key back into `.env.keys`:

```console
$ dotenvx armor down
```
{: copy="dotenvx armor down"}

Keep `.env.keys` out of source control.

See [Armor commands](/docs/cli/armor/introduction/) for teams, tokens, and other options.
