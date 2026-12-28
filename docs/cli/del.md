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
$ dx del HELLO
◇ removed HELLO (.env)
```
{: copy="dx del HELLO"}

Try each example in a separate, empty directory using a POSIX shell. All values below are sample data.

## Delete one assignment

Delete a key by name. Inspect the file afterwards to see the remaining assignment.

```console
$ printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
$ dx del HELLO
◇ removed HELLO (.env)
$ cat .env
PORT=3000
```
{: copy="printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
dx del HELLO
cat .env"}

## `--file` (-f)

Choose the env file to edit. Deleting a key from the production file leaves the default `.env` alone.

```console
$ echo 'HELLO=World' > .env
$ echo 'HELLO=production' > .env.production
$ dx del HELLO -f .env.production
◇ removed HELLO (.env.production)
$ dx get HELLO
World
```
{: copy="echo 'HELLO=World' > .env
echo 'HELLO=production' > .env.production
dx del HELLO -f .env.production
dx get HELLO"}

## Missing key

Deleting an absent key from an existing file reports no change. You can repeat the command after a successful deletion.

```console
$ echo 'HELLO=World' > .env
$ dx del HELLO
◇ removed HELLO (.env)
$ dx del HELLO
○ no change (.env)
```
{: copy="echo 'HELLO=World' > .env
dx del HELLO
dx del HELLO"}

## `--quiet` (-q)

Suppress informational diagnostics.

```console
$ echo 'HELLO=World' > .env
$ dx --quiet del HELLO
$ cat .env
```
{: copy="echo 'HELLO=World' > .env
dx --quiet del HELLO
cat .env"}

## `--verbose` (-v)

Show loading details on stderr.

```console
$ echo 'HELLO=World' > .env
$ dx --verbose del HELLO
$ cat .env
```
{: copy="echo 'HELLO=World' > .env
dx --verbose del HELLO
cat .env"}

## `--debug` (-d)

Show diagnostic details on stderr.

```console
$ echo 'HELLO=World' > .env
$ dx --debug del HELLO
$ cat .env
```
{: copy="echo 'HELLO=World' > .env
dx --debug del HELLO
cat .env"}

## `--log-level` (-l)

Select `error`, `warn`, `info`, `verbose`, or `debug`. At `warn`, routine informational messages are suppressed.

```console
$ echo 'HELLO=World' > .env
$ dx --log-level warn del HELLO
$ cat .env
```
{: copy="echo 'HELLO=World' > .env
dx --log-level warn del HELLO
cat .env"}

## `--help` (-h)

List the arguments and flags available in your installed build.

```console
$ dx del --help
```
{: copy="dx del --help"}
