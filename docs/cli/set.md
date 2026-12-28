---
doc_type: cli
title: Set
description: Set an environment variable in an env file.
permalink: "/docs/cli/set/"
redirect_from:
- "/docs/ref/cli/set/"
- "/docs/ref/cli/set"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Options
options:
- title: set --file
  href: "/docs/cli/set-key-value-f/"
- title: set --keys-file
  href: "/docs/cli/set-key-value-fk/"
- title: set --token
  href: "/docs/cli/set-token/"
- title: set --encrypt
  href: "/docs/cli/set-key-value-encrypt/"
- title: set --plain
  href: "/docs/cli/set-key-value-plain/"
- title: set --custody
  href: "/docs/cli/set/#custody"
- title: set --algo
  href: "/docs/cli/set/#algo"
- title: set --no-create
  href: "/docs/cli/set-key-value-no-create/"
- title: set KEY value
  href: "/docs/cli/set-key-value/"
- title: set KEY_PLAIN value
  href: "/docs/cli/set-key-plain-suffix/"
- title: set KEY "value with spaces"
  href: "/docs/cli/set-key-value-with-spaces/"
- title: set KEY -- "- + * ÷"
  href: "/docs/cli/set-key-value-with-leading-dash/"
command: dotenvx set
global_options: true
---

```console
$ dx set HELLO World
◈ encrypted HELLO (.env) (03F 90F) — private key stored in Keychain
```
{: copy="dx set HELLO World"}

Try each example in a separate, empty directory using a POSIX shell. All values below are sample data.

## Create or update a key

Set the value in `.env`. Dotenvx creates a missing file by default and updates an existing assignment on subsequent calls. This example uses plaintext so you can inspect the result.

```console
$ dx set HELLO World --plain
◇ set HELLO (.env)
$ dx set HELLO again --plain
◇ set HELLO (.env)
$ cat .env
HELLO="again"
```
{: copy="dx set HELLO World --plain
dx set HELLO again --plain
cat .env"}

## `--file` (-f)

Write to a specific env file. The default `.env` and the production file can hold different values.

```console
$ echo 'HELLO=World' > .env
$ dx set HELLO production -f .env.production --plain
◇ set HELLO (.env.production)
$ dx get HELLO -f .env.production
production
$ dx get HELLO
World
```
{: copy="echo 'HELLO=World' > .env
dx set HELLO production -f .env.production --plain
dx get HELLO -f .env.production
dx get HELLO"}

## `--keys-file` (-fk)

Choose where `.env.keys` custody stores the private key. Use the same key-file path to read the encrypted value.

```console
$ mkdir -p private
$ dx set HELLO World --custody env-keys -fk private/.env.keys
$ dx get HELLO -fk private/.env.keys
World
```
{: copy="mkdir -p private
dx set HELLO World --custody env-keys -fk private/.env.keys
dx get HELLO -fk private/.env.keys"}

## `--encrypt`

Request encrypted storage explicitly. Encryption is the default for an ordinary key in a file without a storage policy. Read back the resolved value with `get`.

```console
$ dx set HELLO World --encrypt
$ dx get HELLO
World
```
{: copy="dx set HELLO World --encrypt
dx get HELLO"}

## `--plain`

Store a readable assignment. This is useful for nonsecret configuration such as a port number.

```console
$ dx set PORT 3000 --plain
◇ set PORT (.env)
$ cat .env
PORT="3000"
```
{: copy="dx set PORT 3000 --plain
cat .env"}

## `--custody`
{: #custody}

Choose where a new private key is stored when the file has no key yet: `keyring`, `env-keys`, `armor`, `1password`, or `bitwarden`. Without it, Dotenvx uses your OS keyring and falls back to `.env.keys`. It cannot be combined with `--plain`.

```console
$ dx set HELLO World --custody env-keys
```
{: copy="dx set HELLO World --custody env-keys"}

## `--algo`
{: #algo}

Use `--algo mlkem768` to create a new ML-KEM-768 keypair for a fresh file. New files default to `secp256k1`. It cannot be combined with `--plain`.

```console
$ dx set HELLO World --algo mlkem768
```
{: copy="dx set HELLO World --algo mlkem768"}

## `--no-create`

Require the target file to exist. In an empty directory this command exits with status 1.

```console
$ dx set HELLO World -f .env.production --no-create
☠ [MISSING_ENV_FILE] missing file (.env.production). fix: [https://github.com/dotenvx/dotenvx/issues/484]
```
{: copy="dx set HELLO World -f .env.production --no-create"}

## The `_PLAIN` suffix

A key ending in `_PLAIN` stays readable without passing `--plain`. The suffix is part of the variable name.

```console
$ dx set HELLO_PLAIN World
◇ set HELLO_PLAIN (.env)
$ cat .env
HELLO_PLAIN="World"
```
{: copy="dx set HELLO_PLAIN World
cat .env"}

## Values with spaces

Quote a value containing spaces so the shell passes it as one argument.

```console
$ dx set GREETING 'Hello World' --plain
◇ set GREETING (.env)
$ dx get GREETING
Hello World
```
{: copy="dx set GREETING 'Hello World' --plain
dx get GREETING"}

## Values beginning with a dash

Place options before `--` and the value after it to keep a leading dash from being parsed as an option.

```console
$ dx set SYMBOLS --plain -- '- + * ÷'
◇ set SYMBOLS (.env)
$ dx get SYMBOLS
- + * ÷
```
{: copy="dx set SYMBOLS --plain -- '- + * ÷'
dx get SYMBOLS"}

## `--token` (Armor)

The [Armor token option](/docs/cli/set-token/) supplies a token. With `DOTENVX_ARMOR_TOKEN` already configured:

```console
$ dx set HELLO World --token "$DOTENVX_ARMOR_TOKEN"
```
{: copy="dx set HELLO World --token \"$DOTENVX_ARMOR_TOKEN\""}

## `--quiet` (-q)

Suppress informational diagnostics.

```console
$ echo 'HELLO=World' > .env
$ dx --quiet set HELLO World --plain
$ cat .env
HELLO=World
```
{: copy="echo 'HELLO=World' > .env
dx --quiet set HELLO World --plain
cat .env"}

## `--verbose` (-v)

Show loading details on stderr.

```console
$ echo 'HELLO=World' > .env
$ dx --verbose set HELLO World --plain
$ cat .env
HELLO=World
```
{: copy="echo 'HELLO=World' > .env
dx --verbose set HELLO World --plain
cat .env"}

## `--debug` (-d)

Show diagnostic details on stderr.

```console
$ echo 'HELLO=World' > .env
$ dx --debug set HELLO World --plain
$ cat .env
HELLO=World
```
{: copy="echo 'HELLO=World' > .env
dx --debug set HELLO World --plain
cat .env"}

## `--log-level` (-l)

Select `error`, `warn`, `info`, `verbose`, or `debug`. At `warn`, routine informational messages are suppressed.

```console
$ echo 'HELLO=World' > .env
$ dx --log-level warn set HELLO World --plain
$ cat .env
HELLO=World
```
{: copy="echo 'HELLO=World' > .env
dx --log-level warn set HELLO World --plain
cat .env"}

## `--help` (-h)

List the arguments and flags available in your installed build.

```console
$ dx set --help
```
{: copy="dx set --help"}
