---
doc_type: cli
title: keyring show
description: Print a stored keypair.
permalink: "/docs/cli/keyring/show/"
command: dotenvx keyring show
eyebrow: dotenvx keyring
eyebrow_href: "/docs/cli/keyring/"
global_options: true
options:
- title: keyring show --pretty-print
  href: "/docs/cli/keyring/show-pretty-print/"
---

Print a stored keypair.

```console
$ dotenvx keyring show "$DOTENV_PUBLIC_KEY"
```
{: copy="dotenvx keyring show \"$DOTENV_PUBLIC_KEY\""}

Replace DOTENV_PUBLIC_KEY with the public key of the stored keypair. The JSON output includes its private key.

## Select a stored keypair

Supply the public key of the pair you want to retrieve. Replace the example identifier with that public key. Redirecting stdout keeps the private key out of the terminal.

```console
$ dotenvx keyring show example-public-key > /dev/null
```
{: copy="dotenvx keyring show example-public-key > /dev/null"}

## --pretty-print

Request indented JSON. To inspect its field names without displaying their values, pipe the result to jq.

```console
$ dotenvx keyring show example-public-key --pretty-print | jq -r 'keys[]'
```
{: copy="dotenvx keyring show example-public-key --pretty-print | jq -r 'keys[]'"}
