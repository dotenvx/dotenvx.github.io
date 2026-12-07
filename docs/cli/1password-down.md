---
doc_type: cli
title: 1password down
description: Move a private key from 1Password into your OS keyring.
permalink: "/docs/cli/1password-down/"
command: dotenvx 1password down
eyebrow: dotenvx 1password
eyebrow_href: "/docs/cli/1password/"
global_options: true
options:
- title: 1password down --file
  href: "/docs/cli/1password-down-f/"
- title: 1password down --keys-file
  href: "/docs/cli/1password-down-fk/"
---

```console
$ dotenvx 1password down
```
{: copy="dotenvx 1password down"}

Requires the 1password build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

## --file (-f)

Move the private key for a specific encrypted env file from 1Password into your OS keyring. To export it to .env.keys afterward, run [dotenvx keyring down](/docs/cli/keyring/down/). This example selects the key for .env.staging.

```console
$ dotenvx 1password down -f .env.staging
```
{: copy="dotenvx 1password down -f .env.staging"}

## Select the local key file (-fk)

Write the private key to a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx 1password down -fk ../project.keys
```
{: copy="dotenvx 1password down -fk ../project.keys"}
