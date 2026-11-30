---
doc_type: cli
title: pull
eyebrow: dotenvx native
eyebrow_href: "/docs/cli/native/"
description: Copy a private key from the secret store into .env.keys.
permalink: "/docs/cli/native/pull/"
redirect_from:
- "/docs/ref/cli/native/pull/"
- "/docs/ref/cli/native/pull"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Native
  href: "/docs/cli/native/"
command: dotenvx native pull
global_options: true
options:
- title: native pull --file
  href: "/docs/cli/native-pull-f/"
- title: native pull --keys-file
  href: "/docs/cli/native-pull-fk/"
---

```console
$ dotenvx native pull
```
{: copy="dotenvx native pull"}

Requires the native build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The short flags below are available in Dotenvx 2.38.2. Its help spells the local key-file option --env-keys-file.

## --file (-f)

Copy the private key for a specific encrypted env file from the OS secret store into the local key file. This example selects the key for .env.staging.

```console
$ dotenvx native pull -f .env.staging
```
{: copy="dotenvx native pull -f .env.staging"}

## Select the local key file (-fk)

Write the private key to a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx native pull -fk ../project.keys
```
{: copy="dotenvx native pull -fk ../project.keys"}
