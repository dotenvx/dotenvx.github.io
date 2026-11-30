---
doc_type: cli
title: Del
description: Delete an environment variable from an env file.
permalink: "/docs/cli/del/"
redirect_from:
- "/docs/ref/cli/del/"
- "/docs/ref/cli/del"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Options
options:
- title: del --file
  href: "/docs/cli/del-key-f/"
- title: del KEY
  href: "/docs/cli/del-key/"
command: dotenvx del
global_options: true
---

```console
$ dotenvx del HELLO
◇ removed HELLO (.env)
```
{: copy="dotenvx del HELLO"}

Try each example in a separate, empty directory using a POSIX shell. All values below are sample data.

## Delete one assignment

Delete a key by name. Inspect the file afterwards to see the remaining assignment.

```console
$ printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
$ dotenvx del HELLO
◇ removed HELLO (.env)
$ cat .env
PORT=3000
```
{: copy="printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
dotenvx del HELLO
cat .env"}

## `--file` (-f)

Choose the env file to edit. Deleting a key from the production file leaves the default `.env` alone.

```console
$ echo 'HELLO=World' > .env
$ echo 'HELLO=production' > .env.production
$ dotenvx del HELLO -f .env.production
◇ removed HELLO (.env.production)
$ dotenvx get HELLO
World
```
{: copy="echo 'HELLO=World' > .env
echo 'HELLO=production' > .env.production
dotenvx del HELLO -f .env.production
dotenvx get HELLO"}

## Missing key

Deleting an absent key from an existing file reports no change. You can repeat the command after a successful deletion.

```console
$ echo 'HELLO=World' > .env
$ dotenvx del HELLO
◇ removed HELLO (.env)
$ dotenvx del HELLO
○ no change (.env)
```
{: copy="echo 'HELLO=World' > .env
dotenvx del HELLO
dotenvx del HELLO"}

## `--quiet` (-q)

Suppress informational diagnostics.

```console
$ echo 'HELLO=World' > .env
$ dotenvx --quiet del HELLO
$ cat .env
```
{: copy="echo 'HELLO=World' > .env
dotenvx --quiet del HELLO
cat .env"}

## `--verbose` (-v)

Show loading details on stderr.

```console
$ echo 'HELLO=World' > .env
$ dotenvx --verbose del HELLO
$ cat .env
```
{: copy="echo 'HELLO=World' > .env
dotenvx --verbose del HELLO
cat .env"}

## `--debug` (-d)

Show diagnostic details on stderr.

```console
$ echo 'HELLO=World' > .env
$ dotenvx --debug del HELLO
$ cat .env
```
{: copy="echo 'HELLO=World' > .env
dotenvx --debug del HELLO
cat .env"}

## `--log-level` (-l)

Select `error`, `warn`, `info`, `verbose`, or `debug`. At `warn`, routine informational messages are suppressed.

```console
$ echo 'HELLO=World' > .env
$ dotenvx --log-level warn del HELLO
$ cat .env
```
{: copy="echo 'HELLO=World' > .env
dotenvx --log-level warn del HELLO
cat .env"}

## `--help` (-h)

List the arguments and flags available in your installed build.

```console
$ dotenvx del --help
```
{: copy="dotenvx del --help"}
