---
doc_type: cli
title: bitwarden
description: Manage private keys in Bitwarden.
permalink: "/docs/cli/bitwarden/"
command: dotenvx bitwarden
global_options: true
options_title: Commands
options:
- title: bitwarden up
  href: "/docs/cli/bitwarden/#up"
- title: bitwarden down
  href: "/docs/cli/bitwarden/#down"
- title: bitwarden list
  href: "/docs/cli/bitwarden/#list"
- title: bitwarden show
  href: "/docs/cli/bitwarden/#show"
---

```console
$ dotenvx bitwarden --help
```
{: copy="dotenvx bitwarden --help"}

Requires the bitwarden build feature. Add it with [dotenvx custom --add](/docs/cli/custom-add/).

| Command | What it does |
| --- | --- |
| [`bitwarden up`](#up) | Move a private key from .env.keys into the secret store. |
| [`bitwarden down`](#down) | Move a private key from Bitwarden into your OS keyring. |
| [`bitwarden list`](#list) | List stored project keys. |
| [`bitwarden show`](#show) | Print a stored keypair. |

## bitwarden up
{: #up}

Move a private key from .env.keys into the secret store.

```console
$ dotenvx bitwarden up
```
{: copy="dotenvx bitwarden up"}

### --file (-f)
{: #up-file}

Move the private key for a specific encrypted env file from the local key file into Bitwarden. This example selects the key for .env.staging.

```console
$ dotenvx bitwarden up -f .env.staging
```
{: copy="dotenvx bitwarden up -f .env.staging"}

### Select the local key file (-fk)
{: #up-keys-file}

Read the private key from a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx bitwarden up -fk ../project.keys
```
{: copy="dotenvx bitwarden up -fk ../project.keys"}

## bitwarden down
{: #down}

Move a private key from Bitwarden into your OS keyring.

```console
$ dotenvx bitwarden down
```
{: copy="dotenvx bitwarden down"}

### --file (-f)
{: #down-file}

Move the private key for a specific encrypted env file from Bitwarden into your OS keyring. To export it to .env.keys afterward, run [dotenvx keyring down](/docs/cli/keyring/#down). This example selects the key for .env.staging.

```console
$ dotenvx bitwarden down -f .env.staging
```
{: copy="dotenvx bitwarden down -f .env.staging"}

### Select the local key file (-fk)
{: #down-keys-file}

Write the private key to a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx bitwarden down -fk ../project.keys
```
{: copy="dotenvx bitwarden down -fk ../project.keys"}

## bitwarden list
{: #list}

List stored project keys.

```console
$ dotenvx bitwarden list
```
{: copy="dotenvx bitwarden list"}

### --pretty-print
{: #list-pretty-print}

Indent the JSON listing to inspect the stored project keys.

```console
$ dotenvx bitwarden list --pretty-print
```
{: copy="dotenvx bitwarden list --pretty-print"}

## bitwarden show
{: #show}

Print a stored keypair.

```console
$ dotenvx bitwarden show "$DOTENV_PUBLIC_KEY"
```
{: copy="dotenvx bitwarden show \"$DOTENV_PUBLIC_KEY\""}

Replace DOTENV_PUBLIC_KEY with the public key of the stored keypair. The JSON output includes its private key.

### Select a stored keypair
{: #show-select-a-stored-keypair}

Supply the public key of the pair you want to retrieve. Replace the example identifier with that public key. Redirecting stdout keeps the private key out of the terminal.

```console
$ dotenvx bitwarden show example-public-key > /dev/null
```
{: copy="dotenvx bitwarden show example-public-key > /dev/null"}

### --pretty-print
{: #show-pretty-print}

Request indented JSON. To inspect its field names without displaying their values, pipe the result to jq.

```console
$ dotenvx bitwarden show example-public-key --pretty-print | jq -r 'keys[]'
```
{: copy="dotenvx bitwarden show example-public-key --pretty-print | jq -r 'keys[]'"}
