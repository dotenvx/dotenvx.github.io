---
doc_type: cli
title: 1password
description: Manage private keys in 1Password.
permalink: "/docs/cli/1password/"
command: dotenvx 1password
global_options: true
options_title: Commands
options:
- title: 1password up
  href: "/docs/cli/1password/#up"
- title: 1password down
  href: "/docs/cli/1password/#down"
- title: 1password list
  href: "/docs/cli/1password/#list"
- title: 1password show
  href: "/docs/cli/1password/#show"
---

```console
$ dotenvx 1password --help
```
{: copy="dotenvx 1password --help"}

Requires the 1password build feature. Add it with [dotenvx custom --add](/docs/cli/custom-add/).

| Command | What it does |
| --- | --- |
| [`1password up`](#up) | Move a private key from .env.keys into the secret store. |
| [`1password down`](#down) | Move a private key from 1Password into your OS keyring. |
| [`1password list`](#list) | List stored project keys. |
| [`1password show`](#show) | Print a stored keypair. |

## 1password up
{: #up}

Move a private key from .env.keys into the secret store.

```console
$ dotenvx 1password up
```
{: copy="dotenvx 1password up"}

### --file (-f)
{: #up-file}

Move the private key for a specific encrypted env file from the local key file into 1Password. This example selects the key for .env.staging.

```console
$ dotenvx 1password up -f .env.staging
```
{: copy="dotenvx 1password up -f .env.staging"}

### Select the local key file (-fk)
{: #up-keys-file}

Read the private key from a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx 1password up -fk ../project.keys
```
{: copy="dotenvx 1password up -fk ../project.keys"}

## 1password down
{: #down}

Move a private key from 1Password into your OS keyring.

```console
$ dotenvx 1password down
```
{: copy="dotenvx 1password down"}

### --file (-f)
{: #down-file}

Move the private key for a specific encrypted env file from 1Password into your OS keyring. To export it to .env.keys afterward, run [dotenvx keyring down](/docs/cli/keyring/#down). This example selects the key for .env.staging.

```console
$ dotenvx 1password down -f .env.staging
```
{: copy="dotenvx 1password down -f .env.staging"}

### Select the local key file (-fk)
{: #down-keys-file}

Write the private key to a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx 1password down -fk ../project.keys
```
{: copy="dotenvx 1password down -fk ../project.keys"}

## 1password list
{: #list}

List stored project keys.

```console
$ dotenvx 1password list
```
{: copy="dotenvx 1password list"}

### --pretty-print
{: #list-pretty-print}

Indent the JSON listing to inspect the stored project keys.

```console
$ dotenvx 1password list --pretty-print
```
{: copy="dotenvx 1password list --pretty-print"}

## 1password show
{: #show}

Print a stored keypair.

```console
$ dotenvx 1password show "$DOTENV_PUBLIC_KEY"
```
{: copy="dotenvx 1password show \"$DOTENV_PUBLIC_KEY\""}

Replace DOTENV_PUBLIC_KEY with the public key of the stored keypair. The JSON output includes its private key.

### Select a stored keypair
{: #show-select-a-stored-keypair}

Supply the public key of the pair you want to retrieve. Replace the example identifier with that public key. Redirecting stdout keeps the private key out of the terminal.

```console
$ dotenvx 1password show example-public-key > /dev/null
```
{: copy="dotenvx 1password show example-public-key > /dev/null"}

### --pretty-print
{: #show-pretty-print}

Request indented JSON. To inspect its field names without displaying their values, pipe the result to jq.

```console
$ dotenvx 1password show example-public-key --pretty-print | jq -r 'keys[]'
```
{: copy="dotenvx 1password show example-public-key --pretty-print | jq -r 'keys[]'"}
