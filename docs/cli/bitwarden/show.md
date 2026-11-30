---
doc_type: cli
title: bitwarden show
description: Print a stored keypair.
permalink: "/docs/cli/bitwarden/show/"
command: dotenvx bitwarden show
eyebrow: dotenvx bitwarden
eyebrow_href: "/docs/cli/bitwarden/"
global_options: true
options:
- title: bitwarden show --pretty-print
  href: "/docs/cli/bitwarden/show-pretty-print/"
---

Print a stored keypair.

```console
$ dotenvx bitwarden show "$DOTENV_PUBLIC_KEY"
```
{: copy="dotenvx bitwarden show \"$DOTENV_PUBLIC_KEY\""}

Replace DOTENV_PUBLIC_KEY with the public key of the stored keypair. The JSON output includes its private key.

Requires the bitwarden build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

These examples use the syntax documented for the feature-enabled build.

## Select a stored keypair

Supply the public key of the pair you want to retrieve. Replace the example identifier with that public key. Redirecting stdout keeps the private key out of the terminal.

```console
$ dotenvx bitwarden show example-public-key > /dev/null
```
{: copy="dotenvx bitwarden show example-public-key > /dev/null"}

## --pretty-print

Request indented JSON. To inspect its field names without displaying their values, pipe the result to jq.

```console
$ dotenvx bitwarden show example-public-key --pretty-print | jq -r 'keys[]'
```
{: copy="dotenvx bitwarden show example-public-key --pretty-print | jq -r 'keys[]'"}
