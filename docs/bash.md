---
title: "Bash"
social_title: "Encrypt a .env file in Bash"
description: "Encrypt a .env file in Bash with dotenvx, commit it safely, and inject its secrets at runtime."
icon: bash
permalink: /docs/bash/
redirect_from:
  - /docs/secrets-in-bash/
  - /docs/secrets-in-bash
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
