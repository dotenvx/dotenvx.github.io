---
doc_type: cli
title: armor show
description: Print a stored keypair.
permalink: "/docs/cli/armor/show/"
command: dotenvx armor show
eyebrow: dotenvx armor
eyebrow_href: "/docs/cli/armor/introduction/"
global_options: true
options:
- title: armor show --pretty-print
  href: "/docs/cli/armor/show-pretty-print/"
- title: armor show --token
  href: "/docs/cli/armor/show-token/"
- title: armor show --team
  href: "/docs/cli/armor/show-team/"
---

Print a stored keypair.

```console
$ dotenvx armor show "$DOTENV_PUBLIC_KEY"
```
{: copy="dotenvx armor show \"$DOTENV_PUBLIC_KEY\""}

Replace DOTENV_PUBLIC_KEY with the public key of the stored keypair. The JSON output includes its private key.

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

These examples follow the published Armor option references. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## --pretty-print

Format the JSON for inspection. Replace example-public-key with the public key. The command returns a private key, so the example discards stdout.

```console
$ dotenvx armor show example-public-key --pretty-print > /dev/null
```
{: copy="dotenvx armor show example-public-key --pretty-print > /dev/null"}

## --token

Use an access token for this request. The example token is a placeholder. Replace example-public-key with the public key. The command returns a private key, so the example discards stdout.

```console
$ dotenvx armor show example-public-key --token example-token > /dev/null
```
{: copy="dotenvx armor show example-public-key --token example-token > /dev/null"}

## --team

Look up a keypair for a particular team. Replace example-public-key with the public key. The command returns a private key, so the example discards stdout.

```console
$ dotenvx armor show example-public-key --team example-team > /dev/null
```
{: copy="dotenvx armor show example-public-key --team example-team > /dev/null"}
