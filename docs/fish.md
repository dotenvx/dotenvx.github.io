---
title: "Fish"
social_title: "Encrypt a .env file in Fish"
description: "Encrypt a .env file in Fish with dotenvx, commit it safely, and inject its secrets at runtime."
icon: fish
permalink: /docs/fish/
redirect_from:
  - /docs/secrets-in-fish/
  - /docs/secrets-in-fish
search_boost: 35
---

## Install

Get the Dotenvx CLI.

```console
$ curl -sfS https://dotenvx.sh | sh
```
{: copy="curl -sfS https://dotenvx.sh | sh"}

## Encrypt

Encrypt your .env file.

```console
$ dx encrypt
```
{: copy="dx encrypt"}

## Inject

Then inject your encrypted secrets at runtime with dx run.

```console
$ dx run --quiet -- sh -c 'echo Hello $HELLO'
```
{: copy="dx run --quiet -- sh -c 'echo Hello $HELLO'"}
