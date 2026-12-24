---
doc_type: cli
title: Keyring
description: Manage private keys in your OS secret store.
permalink: "/docs/cli/keyring/"
redirect_from:
- "/docs/cli/native/"
- "/docs/cli/native"
- "/docs/ref/cli/native/"
- "/docs/ref/cli/native"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Commands
options:
- title: keyring up
  href: "/docs/cli/keyring/#up"
- title: keyring down
  href: "/docs/cli/keyring/#down"
- title: keyring list
  href: "/docs/cli/keyring/#list"
- title: keyring show
  href: "/docs/cli/keyring/#show"
platforms:
- id: macos
  label: macOS
  format: cli
  code: "$ dotenvx keyring list"
  copy_text: dotenvx keyring list
- id: windows
  label: Windows
  format: cli
  code: "$ dotenvx keyring list"
  copy_text: dotenvx keyring list
- id: linux
  label: Linux
  format: cli
  code: "$ dotenvx keyring list"
  copy_text: dotenvx keyring list
command: dotenvx keyring
global_options: true
---

Keyring uses your operating system's secret store: macOS Keychain, Windows Credential Manager, or Linux Secret Service. It is the default custody for new private keys.

{% include components/design-choice-code.html
  items=page.platforms
  selected="macos"
  lines=1
  aria_label="Operating system"
%}

On Linux, `secret-tool` and an available Secret Service are required.

Keyring is included in the default install. The legacy `dotenvx native` spelling still works as an alias.

| Command | What it does |
| --- | --- |
| [`keyring up`](#up) | Move a private key from .env.keys into your OS keyring. |
| [`keyring down`](#down) | Move a private key from your OS keyring into .env.keys. |
| [`keyring list`](#list) | List stored project keys. |
| [`keyring show`](#show) | Print a stored keypair. |

## keyring up
{: #up}

[Watch demo]({{ site.data.videos['cli-native-up'].url }})

Move a private key from `.env.keys` into your OS secret store.

```console
$ dotenvx keyring up
```
{: copy="dotenvx keyring up"}

### --file (-f)
{: #up-file}

Move the private key for a specific encrypted env file from the local key file into the OS secret store. This example selects the key for .env.staging.

```console
$ dotenvx keyring up -f .env.staging
```
{: copy="dotenvx keyring up -f .env.staging"}

### Select the local key file (-fk)
{: #up-keys-file}

Read the private key from a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx keyring up -fk ../project.keys
```
{: copy="dotenvx keyring up -fk ../project.keys"}

## keyring down
{: #down}

Move a private key from your OS keyring into .env.keys.

```console
$ dotenvx keyring down
```
{: copy="dotenvx keyring down"}

### --file (-f)
{: #down-file}

Move the private key for a specific encrypted env file from the OS secret store into the local key file. This example selects the key for .env.staging.

```console
$ dotenvx keyring down -f .env.staging
```
{: copy="dotenvx keyring down -f .env.staging"}

### Select the local key file (-fk)
{: #down-keys-file}

Write the private key to a separate local key file. Use a path outside the repository when keeping keys separate from your project.

```console
$ dotenvx keyring down -fk ../project.keys
```
{: copy="dotenvx keyring down -fk ../project.keys"}

## keyring list
{: #list}

List stored project keys.

```console
$ dotenvx keyring list
```
{: copy="dotenvx keyring list"}

### --pretty-print
{: #list-pretty-print}

Indent the JSON listing to inspect the stored project keys.

```console
$ dotenvx keyring list --pretty-print
```
{: copy="dotenvx keyring list --pretty-print"}

## keyring show
{: #show}

Print a stored keypair.

```console
$ dotenvx keyring show "$DOTENV_PUBLIC_KEY"
```
{: copy="dotenvx keyring show \"$DOTENV_PUBLIC_KEY\""}

Replace DOTENV_PUBLIC_KEY with the public key of the stored keypair. The JSON output includes its private key.

### Select a stored keypair
{: #show-select-a-stored-keypair}

Supply the public key of the pair you want to retrieve. Replace the example identifier with that public key. Redirecting stdout keeps the private key out of the terminal.

```console
$ dotenvx keyring show example-public-key > /dev/null
```
{: copy="dotenvx keyring show example-public-key > /dev/null"}

### --pretty-print
{: #show-pretty-print}

Request indented JSON. To inspect its field names without displaying their values, pipe the result to jq.

```console
$ dotenvx keyring show example-public-key --pretty-print | jq -r 'keys[]'
```
{: copy="dotenvx keyring show example-public-key --pretty-print | jq -r 'keys[]'"}
