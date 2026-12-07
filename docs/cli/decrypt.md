---
doc_type: cli
title: Decrypt
description: Decrypt env files.
permalink: "/docs/cli/decrypt/"
redirect_from:
- "/docs/advanced/decrypt"
- "/docs/advanced/decrypt/"
- "/docs/ref/cli/decrypt"
- "/docs/ref/cli/decrypt/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Options
options:
- title: decrypt --file
  href: "/docs/cli/decrypt-f/"
- title: decrypt --keys-file
  href: "/docs/cli/decrypt-fk/"
- title: decrypt --token
  href: "/docs/cli/decrypt-token/"
- title: decrypt --stdout
  href: "/docs/cli/decrypt-stdout/"
command: dotenvx decrypt
global_options: true
---

```console
$ dotenvx decrypt
◇ decrypted .env (03F 90F) — private key stored in Keychain
```
{: copy="dotenvx decrypt"}

Use [Dotenv.toml storage policy](/docs/dotenv-toml/) to select which values remain encrypted or plaintext.

Run each example in its own empty directory with a POSIX shell. The examples use dummy values and pass `--custody env-keys` to keep the private key in a local key file.

## Decrypt in place

Decrypt values in the default `.env` file with the matching private key. This writes plaintext to disk. The final command shows the restored sample assignment.

```console
$ echo 'HELLO=World' > .env
$ dotenvx encrypt --custody env-keys
$ dotenvx decrypt
$ grep '^HELLO=' .env
HELLO=World
```
{: copy="echo 'HELLO=World' > .env
dotenvx encrypt --custody env-keys
dotenvx decrypt
grep '^HELLO=' .env"}

## `--file` (-f)

Select a different env file, such as `.env.production`. The default target is `.env`. Here only the production file is decrypted.

```console
$ echo 'HELLO=production' > .env.production
$ dotenvx encrypt -f .env.production
$ dotenvx decrypt -f .env.production
$ grep '^HELLO=' .env.production
HELLO=production
```
{: copy="echo 'HELLO=production' > .env.production
dotenvx encrypt -f .env.production
dotenvx decrypt -f .env.production
grep '^HELLO=' .env.production"}

## `--keys-file` (-fk)

Read the matching private key from a separate location. By default, Dotenvx uses the `.env.keys` file beside the env file. Use the same key-file path when reading the result.

```console
$ echo 'HELLO=World' > .env
$ mkdir -p private
$ dotenvx encrypt -fk private/.env.keys
$ dotenvx decrypt -fk private/.env.keys
$ grep '^HELLO=' .env
HELLO=World
```
{: copy="echo 'HELLO=World' > .env
mkdir -p private
dotenvx encrypt -fk private/.env.keys
dotenvx decrypt -fk private/.env.keys
grep '^HELLO=' .env"}

## `--stdout`

Write the decrypted document to stdout and keep the input encrypted. Redirecting stdout creates a plaintext copy. The last two commands check each file separately.

```console
$ echo 'HELLO=World' > .env
$ dotenvx encrypt --custody env-keys
$ dotenvx decrypt --stdout > readable.env
$ grep '^HELLO=' readable.env
HELLO=World
$ grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
HELLO is encrypted
```
{: copy="echo 'HELLO=World' > .env
dotenvx encrypt --custody env-keys
dotenvx decrypt --stdout > readable.env
grep '^HELLO=' readable.env
grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'"}

## Storage policy

To make only PORT readable on disk, change its storage policy to plaintext and run decrypt. HELLO keeps its encrypted storage policy.

```console
$ printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
$ dotenvx encrypt --custody env-keys
$ printf '%s\n' '[env.HELLO]' 'storage = "encrypted"' '[env.PORT]' 'storage = "plaintext"' > Dotenv.toml
$ dotenvx decrypt
$ grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
HELLO is encrypted
$ grep '^PORT=' .env
PORT=3000
```
{: copy="printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
dotenvx encrypt --custody env-keys
printf '%s\n' '[env.HELLO]' 'storage = \"encrypted\"' '[env.PORT]' 'storage = \"plaintext\"' > Dotenv.toml
dotenvx decrypt
grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
grep '^PORT=' .env"}

## `--token` (Armor)

The [Armor token option](/docs/cli/decrypt-token/) supplies a token for armored keys. The linked guide uses the token already provided by your deployment environment.

```console
$ dotenvx decrypt --token "$DOTENVX_ARMOR_TOKEN"
```
{: copy="dotenvx decrypt --token \"$DOTENVX_ARMOR_TOKEN\""}

## `--quiet` (-q)

Suppress informational diagnostics. Check the resulting assignment after the command.

```console
$ echo 'HELLO=World' > .env
$ dotenvx encrypt --custody env-keys
$ dotenvx --quiet decrypt
$ grep '^HELLO=' .env
HELLO=World
```
{: copy="echo 'HELLO=World' > .env
dotenvx encrypt --custody env-keys
dotenvx --quiet decrypt
grep '^HELLO=' .env"}

## `--verbose` (-v)

Show loading details on stderr. Check the resulting assignment after the command.

```console
$ echo 'HELLO=World' > .env
$ dotenvx encrypt --custody env-keys
$ dotenvx --verbose decrypt
$ grep '^HELLO=' .env
HELLO=World
```
{: copy="echo 'HELLO=World' > .env
dotenvx encrypt --custody env-keys
dotenvx --verbose decrypt
grep '^HELLO=' .env"}

## `--debug` (-d)

Show diagnostic details on stderr. Check the resulting assignment after the command.

```console
$ echo 'HELLO=World' > .env
$ dotenvx encrypt --custody env-keys
$ dotenvx --debug decrypt
$ grep '^HELLO=' .env
HELLO=World
```
{: copy="echo 'HELLO=World' > .env
dotenvx encrypt --custody env-keys
dotenvx --debug decrypt
grep '^HELLO=' .env"}

## `--log-level` (-l)

Choose `error`, `warn`, `info`, `verbose`, or `debug`. With `warn`, successful operations omit informational messages. Check the resulting assignment after the command.

```console
$ echo 'HELLO=World' > .env
$ dotenvx encrypt --custody env-keys
$ dotenvx --log-level warn decrypt
$ grep '^HELLO=' .env
HELLO=World
```
{: copy="echo 'HELLO=World' > .env
dotenvx encrypt --custody env-keys
dotenvx --log-level warn decrypt
grep '^HELLO=' .env"}

## `--help` (-h)

List the flags available for this command in your installed build.

```console
$ dotenvx decrypt --help
```
{: copy="dotenvx decrypt --help"}
