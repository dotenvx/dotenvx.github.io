---
doc_type: cli
title: Keypair
description: Print public and private keys for env files.
permalink: "/docs/cli/keypair/"
redirect_from:
- "/docs/advanced/keypair"
- "/docs/advanced/keypair/"
- "/docs/ref/cli/keypair"
- "/docs/ref/cli/keypair/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Options
options:
- title: keypair --file
  href: "/docs/cli/keypair-f/"
- title: keypair --keys-file
  href: "/docs/cli/keypair-fk/"
- title: keypair --token
  href: "/docs/cli/keypair-token/"
- title: keypair --pretty-print
  href: "/docs/cli/keypair-pretty-print/"
- title: keypair --format
  href: "/docs/cli/keypair-format/"
- title: keypair KEY
  href: "/docs/cli/keypair-key/"
- title: keypair --format json
  href: "/docs/cli/keypair-json/"
- title: keypair --format shell
  href: "/docs/cli/keypair-shell/"
command: dotenvx keypair
global_options: true
---

```console
$ dotenvx keypair
{"DOTENV_PUBLIC_KEY":"<publicKey>","DOTENV_PRIVATE_KEY":"<privateKey>"}
```
{: copy="dotenvx keypair"}

The default JSON output includes the private key. Select a public key by name when that is all you need. If a trusted local program needs the private key, pipe the output directly to it. Keep key values out of terminal recordings, CI logs, and shared files.

These examples use a POSIX shell, jq, and dummy values. Run the first example in an empty directory and choose Classic custody if prompted. The later examples use those files.

## Inspect the key names

Encrypt a sample file, then list the fields in the JSON object. jq prints only the names.

```console
$ echo 'HELLO=example' > .env
$ dotenvx encrypt
$ dotenvx keypair | jq -r 'keys[]'
DOTENV_KEY_CUSTODY
DOTENV_PRIVATE_KEY
DOTENV_PUBLIC_KEY
```
{: copy="echo 'HELLO=example' > .env
dotenvx encrypt
dotenvx keypair | jq -r 'keys[]'"}

## Select one key

Pass the environment variable name as the optional KEY argument. This selects just the public key.

```console
$ dotenvx keypair DOTENV_PUBLIC_KEY
```
{: copy="dotenvx keypair DOTENV_PUBLIC_KEY"}

## `--file` (-f)

Choose the env file to inspect. For .env.production, the public key name ends in _PRODUCTION.

```console
$ echo 'HELLO=production' > .env.production
$ dotenvx encrypt -f .env.production
$ dotenvx keypair -f .env.production DOTENV_PUBLIC_KEY_PRODUCTION
```
{: copy="echo 'HELLO=production' > .env.production
dotenvx encrypt -f .env.production
dotenvx keypair -f .env.production DOTENV_PUBLIC_KEY_PRODUCTION"}

## `--keys-file` (-fk)

By default, Dotenvx looks for .env.keys beside the env file. This example puts the key file in a separate directory and checks that Dotenvx can read the matching private key there.

```console
$ mkdir -m 700 keys
$ echo 'HELLO=staging' > .env.staging
$ dotenvx encrypt -f .env.staging -fk keys/staging.keys
$ dotenvx keypair -f .env.staging -fk keys/staging.keys | jq -e '.DOTENV_PRIVATE_KEY_STAGING | length > 0'
true
```
{: copy="mkdir -m 700 keys
echo 'HELLO=staging' > .env.staging
dotenvx encrypt -f .env.staging -fk keys/staging.keys
dotenvx keypair -f .env.staging -fk keys/staging.keys | jq -e '.DOTENV_PRIVATE_KEY_STAGING | length > 0'"}

## `--pretty-print` (-pp)

Indent the JSON across multiple lines. Here jq reads the formatted object and reports whether it contains a private key.

```console
$ dotenvx keypair -pp | jq -e 'has("DOTENV_PRIVATE_KEY")'
true
```
{: copy="dotenvx keypair -pp | jq -e 'has(\"DOTENV_PRIVATE_KEY\")'"}

## `--format`

Choose json (the default), shell, or colon. All three formats can contain private keys. This checks the shell and colon delimiters without displaying any values.

```console
$ dotenvx keypair --format shell | grep -q '^DOTENV_PUBLIC_KEY=' && echo 'shell assignment found'
$ dotenvx keypair --format colon | grep -q '^DOTENV_PUBLIC_KEY:' && echo 'colon entry found'
shell assignment found
colon entry found
```
{: copy="dotenvx keypair --format shell | grep -q '^DOTENV_PUBLIC_KEY=' && echo 'shell assignment found'
dotenvx keypair --format colon | grep -q '^DOTENV_PUBLIC_KEY:' && echo 'colon entry found'"}

## Global options

Use -v (--verbose), -d (--debug), or -l (--log-level) to control diagnostics. The log levels are error, warn, info, verbose, and debug. Quiet mode (-q, --quiet) still prints the requested result. This example selects a public key and discards its value.

```console
$ dotenvx keypair --log-level error DOTENV_PUBLIC_KEY > /dev/null
```
{: copy="dotenvx keypair --log-level error DOTENV_PUBLIC_KEY > /dev/null"}

## --token (Armor)

Supply an Armor access token for this command. This option applies to Armor-enabled builds. Core 3.0.0-rc2 rejects it.

## Command help

Check the options available in your installed build.

```console
$ dotenvx keypair --help
```
{: copy="dotenvx keypair --help"}
