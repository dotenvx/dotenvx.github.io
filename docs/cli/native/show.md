---
doc_type: cli
title: native show
description: Print a stored keypair.
permalink: "/docs/cli/native/show/"
command: dotenvx native show
eyebrow: dotenvx native
eyebrow_href: "/docs/cli/native/"
global_options: true
options:
- title: native show --pretty-print
  href: "/docs/cli/native/show-pretty-print/"
---

Print a stored keypair.

```console
$ dotenvx native show "$DOTENV_PUBLIC_KEY"
```
{: copy="dotenvx native show \"$DOTENV_PUBLIC_KEY\""}

Replace DOTENV_PUBLIC_KEY with the public key of the stored keypair. The JSON output includes its private key.

Requires the native build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

These examples use the syntax documented for the feature-enabled build.

## Select a stored keypair

Supply the public key of the pair you want to retrieve. Replace the example identifier with that public key. Redirecting stdout keeps the private key out of the terminal.

```console
$ dotenvx native show example-public-key > /dev/null
```
{: copy="dotenvx native show example-public-key > /dev/null"}

## --pretty-print

Request indented JSON. To inspect its field names without displaying their values, pipe the result to jq.

```console
$ dotenvx native show example-public-key --pretty-print | jq -r 'keys[]'
```
{: copy="dotenvx native show example-public-key --pretty-print | jq -r 'keys[]'"}
