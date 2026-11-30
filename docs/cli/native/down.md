---
doc_type: cli
title: down
eyebrow: dotenvx native
eyebrow_href: "/docs/cli/native/"
description: Move a private key from the secret store into .env.keys.
permalink: "/docs/cli/native/down/"
redirect_from:
- "/docs/ref/cli/native/down/"
- "/docs/ref/cli/native/down"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Native
  href: "/docs/cli/native/"
command: dotenvx native down
global_options: true
options:
- title: native down --file
  href: "/docs/cli/native-down-f/"
- title: native down --keys-file
  href: "/docs/cli/native-down-fk/"
---

```console
$ dotenvx native down
```
{: copy="dotenvx native down"}

Requires the native build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The short flags below are available in Dotenvx 2.38.2. Its help spells the local key-file option --env-keys-file.

## --file (-f)

Move the private key for a specific encrypted env file from the OS secret store into the local key file. This example selects the key for .env.staging.

```console
$ dotenvx native down -f .env.staging
```
{: copy="dotenvx native down -f .env.staging"}

## Select the local key file (-fk)

Write the private key to a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx native down -fk ../project.keys
```
{: copy="dotenvx native down -fk ../project.keys"}
