---
doc_type: cli
title: push
eyebrow: dotenvx native
eyebrow_href: "/docs/cli/native/"
description: Copy a private key from .env.keys into the secret store.
permalink: "/docs/cli/native/push/"
redirect_from:
- "/docs/ref/cli/native/push/"
- "/docs/ref/cli/native/push"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Native
  href: "/docs/cli/native/"
command: dotenvx native push
global_options: true
options:
- title: native push --file
  href: "/docs/cli/native-push-f/"
- title: native push --keys-file
  href: "/docs/cli/native-push-fk/"
---

```console
$ dotenvx native push
```
{: copy="dotenvx native push"}

Requires the native build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The short flags below are available in Dotenvx 2.38.2. Its help spells the local key-file option --env-keys-file.

## --file (-f)

Copy the private key for a specific encrypted env file from the local key file into the OS secret store. This example selects the key for .env.staging.

```console
$ dotenvx native push -f .env.staging
```
{: copy="dotenvx native push -f .env.staging"}

## Select the local key file (-fk)

Read the private key from a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx native push -fk ../project.keys
```
{: copy="dotenvx native push -fk ../project.keys"}
