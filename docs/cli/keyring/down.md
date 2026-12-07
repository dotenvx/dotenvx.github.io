---
doc_type: cli
title: down
eyebrow: dotenvx keyring
eyebrow_href: "/docs/cli/keyring/"
description: Move a private key from your OS keyring into .env.keys.
permalink: "/docs/cli/keyring/down/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Keyring
  href: "/docs/cli/keyring/"
command: dotenvx keyring down
global_options: true
options:
- title: keyring down --file
  href: "/docs/cli/keyring-down-f/"
- title: keyring down --keys-file
  href: "/docs/cli/keyring-down-fk/"
---

```console
$ dotenvx keyring down
```
{: copy="dotenvx keyring down"}

## --file (-f)

Move the private key for a specific encrypted env file from the OS secret store into the local key file. This example selects the key for .env.staging.

```console
$ dotenvx keyring down -f .env.staging
```
{: copy="dotenvx keyring down -f .env.staging"}

## Select the local key file (-fk)

Write the private key to a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx keyring down -fk ../project.keys
```
{: copy="dotenvx keyring down -fk ../project.keys"}
