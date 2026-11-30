---
doc_type: cli
title: bitwarden push
description: Copy a private key from .env.keys into the secret store.
permalink: "/docs/cli/bitwarden-push/"
command: dotenvx bitwarden push
eyebrow: dotenvx bitwarden
eyebrow_href: "/docs/cli/bitwarden/"
global_options: true
options:
- title: bitwarden push --file
  href: "/docs/cli/bitwarden-push-f/"
- title: bitwarden push --keys-file
  href: "/docs/cli/bitwarden-push-fk/"
---

```console
$ dotenvx bitwarden push
```
{: copy="dotenvx bitwarden push"}

Requires the bitwarden build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The short flags below are available in Dotenvx 2.38.2. Its help spells the local key-file option --env-keys-file.

## --file (-f)

Copy the private key for a specific encrypted env file from the local key file into Bitwarden. This example selects the key for .env.staging.

```console
$ dotenvx bitwarden push -f .env.staging
```
{: copy="dotenvx bitwarden push -f .env.staging"}

## Select the local key file (-fk)

Read the private key from a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx bitwarden push -fk ../project.keys
```
{: copy="dotenvx bitwarden push -fk ../project.keys"}
