---
doc_type: cli
title: bitwarden up
description: Move a private key from .env.keys into the secret store.
permalink: "/docs/cli/bitwarden-up/"
command: dotenvx bitwarden up
eyebrow: dotenvx bitwarden
eyebrow_href: "/docs/cli/bitwarden/"
global_options: true
options:
- title: bitwarden up --file
  href: "/docs/cli/bitwarden-up-f/"
- title: bitwarden up --keys-file
  href: "/docs/cli/bitwarden-up-fk/"
---

```console
$ dotenvx bitwarden up
```
{: copy="dotenvx bitwarden up"}

Requires the bitwarden build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The short flags below are available in Dotenvx 2.38.2. Its help spells the local key-file option --env-keys-file.

## --file (-f)

Move the private key for a specific encrypted env file from the local key file into Bitwarden. This example selects the key for .env.staging.

```console
$ dotenvx bitwarden up -f .env.staging
```
{: copy="dotenvx bitwarden up -f .env.staging"}

## Select the local key file (-fk)

Read the private key from a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx bitwarden up -fk ../project.keys
```
{: copy="dotenvx bitwarden up -fk ../project.keys"}
