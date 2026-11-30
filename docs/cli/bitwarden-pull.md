---
doc_type: cli
title: bitwarden pull
description: Copy a private key from the secret store into .env.keys.
permalink: "/docs/cli/bitwarden-pull/"
command: dotenvx bitwarden pull
eyebrow: dotenvx bitwarden
eyebrow_href: "/docs/cli/bitwarden/"
global_options: true
options:
- title: bitwarden pull --file
  href: "/docs/cli/bitwarden-pull-f/"
- title: bitwarden pull --keys-file
  href: "/docs/cli/bitwarden-pull-fk/"
---

```console
$ dotenvx bitwarden pull
```
{: copy="dotenvx bitwarden pull"}

Requires the bitwarden build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The short flags below are available in Dotenvx 2.38.2. Its help spells the local key-file option --env-keys-file.

## --file (-f)

Copy the private key for a specific encrypted env file from Bitwarden into the local key file. This example selects the key for .env.staging.

```console
$ dotenvx bitwarden pull -f .env.staging
```
{: copy="dotenvx bitwarden pull -f .env.staging"}

## Select the local key file (-fk)

Write the private key to a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx bitwarden pull -fk ../project.keys
```
{: copy="dotenvx bitwarden pull -fk ../project.keys"}
