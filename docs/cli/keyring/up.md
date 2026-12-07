---
doc_type: cli
title: keyring up
eyebrow: dotenvx keyring
eyebrow_href: "/docs/cli/keyring/"
description: Move a private key from .env.keys into your OS keyring.
permalink: "/docs/cli/keyring/up/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Keyring
  href: "/docs/cli/keyring/"
video: cli-native-up
command: dotenvx keyring up
options_title: Options
options:
- title: keyring up --file
  href: "/docs/cli/keyring/up-f/"
- title: keyring up --keys-file
  href: "/docs/cli/keyring/up-fk/"
global_options: true
---

Move a private key from `.env.keys` into your OS secret store.

```console
$ dotenvx keyring up
```
{: copy="dotenvx keyring up"}

## --file (-f)

Move the private key for a specific encrypted env file from the local key file into the OS secret store. This example selects the key for .env.staging.

```console
$ dotenvx keyring up -f .env.staging
```
{: copy="dotenvx keyring up -f .env.staging"}

## Select the local key file (-fk)

Read the private key from a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx keyring up -fk ../project.keys
```
{: copy="dotenvx keyring up -fk ../project.keys"}
