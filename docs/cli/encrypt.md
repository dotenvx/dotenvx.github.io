---
doc_type: cli
title: Encrypt
description: Encrypt env files.
permalink: "/docs/cli/encrypt/"
redirect_from:
- "/docs/advanced/encrypt"
- "/docs/advanced/encrypt/"
- "/docs/ref/cli/encrypt"
- "/docs/ref/cli/encrypt/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Options
options:
- title: encrypt --file
  href: "/docs/cli/encrypt-f/"
- title: encrypt --keys-file
  href: "/docs/cli/encrypt-fk/"
- title: encrypt --token
  href: "/docs/cli/encrypt-token/"
- title: encrypt --with
  href: "/docs/cli/encrypt-with/"
- title: encrypt --custody
  href: "/docs/cli/encrypt/#custody"
- title: encrypt --algo
  href: "/docs/cli/encrypt/#algo"
- title: encrypt --format
  href: "/docs/cli/encrypt/#format"
- title: encrypt --stdout
  href: "/docs/cli/encrypt-stdout/"
- title: encrypt --no-create
  href: "/docs/cli/encrypt-no-create/"
- title: encrypt KEY_PLAIN
  href: "/docs/cli/encrypt-plain-suffix/"
command: dotenvx encrypt
global_options: true
---

```console
$ dx encrypt
◈ encrypted .env (02F 50C) — private key stored in Keychain
```
{: copy="dx encrypt"}

Use [Dotenv.toml storage policy](/docs/dotenv-toml/) to select which values remain encrypted or plaintext.

Run each example in its own empty directory with a POSIX shell. The examples use dummy values. New private keys go to your OS keyring, or to `.env.keys` when no keyring is available, such as in CI. Use [`--custody`](#custody) to choose.

## Encrypt in place

Encrypt values in the default `.env` file. Dotenvx writes the public key into the env file and stores the matching private key in your OS keyring. Check that the value is encrypted on disk, then read it back with the matching key.

```console
$ echo 'HELLO=World' > .env
$ dx encrypt
$ grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
HELLO is encrypted
$ dx get HELLO
World
```
{: copy="echo 'HELLO=World' > .env
dx encrypt
grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
dx get HELLO"}

## `--file` (-f)

Select a different env file, such as `.env.production`. The default target is `.env`. Here only the production file is encrypted.

```console
$ echo 'HELLO=production' > .env.production
$ dx encrypt -f .env.production
$ dx get HELLO -f .env.production
production
```
{: copy="echo 'HELLO=production' > .env.production
dx encrypt -f .env.production
dx get HELLO -f .env.production"}

## `--keys-file` (-fk)

Choose where `.env.keys` custody writes the private key. By default, Dotenvx uses the `.env.keys` file beside the env file. Use the same key-file path when reading the result.

```console
$ echo 'HELLO=World' > .env
$ mkdir -p private
$ dx encrypt --custody env-keys -fk private/.env.keys
$ dx get HELLO -fk private/.env.keys
World
```
{: copy="echo 'HELLO=World' > .env
mkdir -p private
dx encrypt --custody env-keys -fk private/.env.keys
dx get HELLO -fk private/.env.keys"}

## `--with`

Encrypt for a recipient using their public key. Use a fresh file or one already associated with that key. Here the first file supplies a disposable recipient key pair. Reading the second file uses the recipient’s private-key file.

```console
$ echo 'HELLO=World' > .env
$ dx encrypt --custody env-keys
$ mkdir recipient
$ echo 'HELLO=second' > recipient/.env
$ dx encrypt -f recipient/.env --with "$(dx keypair DOTENV_PUBLIC_KEY)"
$ dx get HELLO -f recipient/.env -fk .env.keys
second
```
{: copy="echo 'HELLO=World' > .env
dx encrypt --custody env-keys
mkdir recipient
echo 'HELLO=second' > recipient/.env
dx encrypt -f recipient/.env --with \"$(dx keypair DOTENV_PUBLIC_KEY)\"
dx get HELLO -f recipient/.env -fk .env.keys"}

## `--custody`
{: #custody}

Choose where a new private key is stored: `keyring`, `env-keys`, `armor`, `1password`, or `bitwarden`. Without it, Dotenvx uses your OS keyring and falls back to `.env.keys` when no keyring is available. Existing keys keep their custody; move them with the custodian's `up` and `down` commands.

```console
$ dx encrypt --custody env-keys
◈ encrypted .env (02F 50C) — private key stored in .env.keys
$ dx encrypt -f .env.production --custody armor
◈ encrypted .env.production (03B 4F8) — private key stored in Armor ⛨
```
{: copy="dx encrypt --custody env-keys
dx encrypt -f .env.production --custody armor"}

`1password` and `bitwarden` require their install features. See [Custody](/docs/custody/) to compare the options.

## `--algo`
{: #algo}

Requires Dotenvx 3.0
{: .main-meta}

Use `--algo mlkem768` to encrypt a fresh plaintext `.env` with post-quantum encryption. New files default to `secp256k1`. This flag does not convert an already encrypted file.

```sh
echo 'HELLO=World' > .env
dx encrypt --algo mlkem768
dx get HELLO --strict --quiet
# World
```

## `--format`
{: #format}

Select `classic` or `3` to migrate the env file and its matching local private keys. This example starts with Classic **format**, converts the file to Format 3, and verifies the value is still readable. Format and key custody are separate choices.

```console
$ echo 'HELLO=World' > .env
$ dx encrypt --format classic
$ dx encrypt --format 3
$ grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
HELLO is encrypted
$ dx get HELLO
World
```
{: copy="echo 'HELLO=World' > .env
dx encrypt --format classic
dx encrypt --format 3
grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
dx get HELLO"}

## `--stdout`

Write the encrypted env document to stdout while leaving the input file readable. Redirect the document to a separate file. Keep the private key generated for the encryption.

```console
$ echo 'HELLO=World' > .env
$ dx encrypt --stdout > encrypted.env
$ grep '^HELLO=' .env
HELLO=World
$ grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' encrypted.env && echo 'Copy is encrypted'
Copy is encrypted
```
{: copy="echo 'HELLO=World' > .env
dx encrypt --stdout > encrypted.env
grep '^HELLO=' .env
grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' encrypted.env && echo 'Copy is encrypted'"}

## `--no-create`

Require the input file to exist. In an empty directory the missing file produces an error and exit status 1.

```console
$ dx encrypt --no-create -f .env.missing
☠ [MISSING_ENV_FILE] missing file (.env.missing). fix: [https://github.com/dotenvx/dotenvx/issues/484]
```
{: copy="dx encrypt --no-create -f .env.missing"}

## The `_PLAIN` suffix

Leave a value readable by giving its variable name the `_PLAIN` suffix. The other assignment in this file is encrypted.

```console
$ printf '%s\n' 'HELLO=World' 'HELLO_PLAIN=visible' > .env
$ dx encrypt
$ grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
HELLO is encrypted
$ grep '^HELLO_PLAIN=' .env
HELLO_PLAIN=visible
```
{: copy="printf '%s\n' 'HELLO=World' 'HELLO_PLAIN=visible' > .env
dx encrypt
grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
grep '^HELLO_PLAIN=' .env"}

## Storage policy

Use a Dotenv.toml policy to encrypt HELLO and keep PORT in plaintext.

```console
$ printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
$ printf '%s\n' '[env.HELLO]' 'storage = "encrypted"' '[env.PORT]' 'storage = "plaintext"' > Dotenv.toml
$ dx encrypt
$ grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
HELLO is encrypted
$ grep '^PORT=' .env
PORT=3000
```
{: copy="printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
printf '%s\n' '[env.HELLO]' 'storage = \"encrypted\"' '[env.PORT]' 'storage = \"plaintext\"' > Dotenv.toml
dx encrypt
grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
grep '^PORT=' .env"}

## `--token` (Armor)

The [Armor token option](/docs/cli/encrypt-token/) supplies a token for armored keys. The linked guide uses the token already provided by your deployment environment.

```console
$ dx encrypt --token "$DOTENVX_ARMOR_TOKEN"
```
{: copy="dx encrypt --token \"$DOTENVX_ARMOR_TOKEN\""}

## `--quiet` (-q)

Suppress informational diagnostics. Check the resulting assignment after the command.

```console
$ echo 'HELLO=World' > .env
$ dx --quiet encrypt
$ grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
HELLO is encrypted
```
{: copy="echo 'HELLO=World' > .env
dx --quiet encrypt
grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'"}

## `--verbose` (-v)

Show loading details on stderr. Check the resulting assignment after the command.

```console
$ echo 'HELLO=World' > .env
$ dx --verbose encrypt
$ grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
HELLO is encrypted
```
{: copy="echo 'HELLO=World' > .env
dx --verbose encrypt
grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'"}

## `--debug` (-d)

Show diagnostic details on stderr. Check the resulting assignment after the command.

```console
$ echo 'HELLO=World' > .env
$ dx --debug encrypt
$ grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
HELLO is encrypted
```
{: copy="echo 'HELLO=World' > .env
dx --debug encrypt
grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'"}

## `--log-level` (-l)

Choose `error`, `warn`, `info`, `verbose`, or `debug`. With `warn`, successful operations omit informational messages. Check the resulting assignment after the command.

```console
$ echo 'HELLO=World' > .env
$ dx --log-level warn encrypt
$ grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'
HELLO is encrypted
```
{: copy="echo 'HELLO=World' > .env
dx --log-level warn encrypt
grep -q '^HELLO=.*DOTENV-CIPHERTEXT-' .env && echo 'HELLO is encrypted'"}

## `--help` (-h)

List the flags available for this command in your installed build.

```console
$ dx encrypt --help
```
{: copy="dx encrypt --help"}
