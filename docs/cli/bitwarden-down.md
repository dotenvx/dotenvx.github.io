---
doc_type: cli
title: bitwarden down
description: Move a private key from the secret store into .env.keys.
permalink: "/docs/cli/bitwarden-down/"
command: dotenvx bitwarden down
eyebrow: dotenvx bitwarden
eyebrow_href: "/docs/cli/bitwarden/"
global_options: true
options:
- title: bitwarden down --file
  href: "/docs/cli/bitwarden-down-f/"
- title: bitwarden down --keys-file
  href: "/docs/cli/bitwarden-down-fk/"
---

```console
$ dotenvx bitwarden down
```
{: copy="dotenvx bitwarden down"}

Requires the bitwarden build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The short flags below are available in Dotenvx 2.38.2. Its help spells the local key-file option --env-keys-file.

## --file (-f)

Move the private key for a specific encrypted env file from Bitwarden into the local key file. This example selects the key for .env.staging.

```console
$ dotenvx bitwarden down -f .env.staging
```
{: copy="dotenvx bitwarden down -f .env.staging"}

## Select the local key file (-fk)

Write the private key to a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx bitwarden down -fk ../project.keys
```
{: copy="dotenvx bitwarden down -fk ../project.keys"}
