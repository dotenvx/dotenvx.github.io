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

Keep your private key in your operating system’s secret store, under your user account. Dotenvx uses the native store for your platform.

## macOS Keychain
{: #keychain}

On macOS, Dotenvx keeps the private key in macOS Keychain, under your user account.

## Windows Credential Manager
{: #credential-manager}

On Windows, Dotenvx keeps the private key in Windows Credential Manager, under your user account.

## Linux Secret Service
{: #secret-service}

On Linux, Dotenvx keeps the private key in your Linux secret store. You need `secret-tool` and an available Secret Service on your desktop session.

## Store

Install the [native feature](/docs/cli/install-add/):

```console
$ dotenvx install --add native
```
{: copy="dotenvx install --add native"}

Start with an [encrypted .env and .env.keys](/docs/custody/classic/), then move the key:

```console
$ dotenvx native up
```
{: copy="dotenvx native up"}

Dotenvx verifies the key in your operating system’s secret store before removing it from `.env.keys`. Your `.env` stays encrypted.

For `.env.production`, add `-f .env.production`.

## Run

```console
$ dotenvx run -- node index.js
```
{: copy="dotenvx run -- node index.js"}

Dotenvx reads the key from your operating system’s secret store before starting your app. Run under the same user account, with access to the secret store.

## Move back

```console
$ dotenvx native down
```
{: copy="dotenvx native down"}

This moves the key back into `.env.keys`. Use `dotenvx native pull` to copy it back while keeping the stored key.

Keep `.env.keys` out of source control. See [native commands](/docs/cli/native/) for more.
