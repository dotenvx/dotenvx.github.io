---
doc_type: cli
title: 1password push
description: Copy a private key from .env.keys into the secret store.
permalink: "/docs/cli/1password-push/"
command: dotenvx 1password push
eyebrow: dotenvx 1password
eyebrow_href: "/docs/cli/1password/"
global_options: true
options:
- title: 1password push --file
  href: "/docs/cli/1password-push-f/"
- title: 1password push --keys-file
  href: "/docs/cli/1password-push-fk/"
---

```console
$ dotenvx 1password push
```
{: copy="dotenvx 1password push"}

Requires the 1password build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The short flags below are available in Dotenvx 2.38.2. Its help spells the local key-file option --env-keys-file.

## --file (-f)

Copy the private key for a specific encrypted env file from the local key file into 1Password. This example selects the key for .env.staging.

```console
$ dotenvx 1password push -f .env.staging
```
{: copy="dotenvx 1password push -f .env.staging"}

## Select the local key file (-fk)

Read the private key from a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx 1password push -fk ../project.keys
```
{: copy="dotenvx 1password push -fk ../project.keys"}
