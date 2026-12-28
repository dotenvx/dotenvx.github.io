---
doc_type: cli
title: Get
description: Read resolved environment variable values.
permalink: "/docs/cli/get/"
redirect_from:
- "/docs/ref/cli/get/"
- "/docs/ref/cli/get"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Options
options:
- title: get --file
  href: "/docs/cli/get-key-f/"
- title: get --keys-file
  href: "/docs/cli/get-key-fk/"
- title: get --env
  href: "/docs/cli/get-key-env/"
- title: get --overload
  href: "/docs/cli/get-key-overload/"
- title: get --strict
  href: "/docs/cli/get-key-strict/"
- title: get --ignore
  href: "/docs/cli/get-key-ignore/"
- title: get --convention
  href: "/docs/cli/get-convention/"
- title: get --token
  href: "/docs/cli/get-token/"
- title: get --all
  href: "/docs/cli/get-all/"
- title: get --pretty-print
  href: "/docs/cli/get-pretty-print/"
- title: get --format
  href: "/docs/cli/get-format/"
- title: get KEY
  href: "/docs/cli/get-key/"
- title: get KEY -f
  href: "/docs/cli/get-key-f/"
- title: get KEY -f directory
  href: "/docs/cli/get-key-f-directory/"
- title: get KEY --convention=nextjs
  href: "/docs/cli/get-key-convention-nextjs/"
- title: get (json)
  href: "/docs/cli/get-json/"
- title: get --format shell
  href: "/docs/cli/get-shell/"
- title: get --format eval
  href: "/docs/cli/get-eval/"
- title: get --format eval-export
  href: "/docs/cli/get-eval-export/"
- title: get --all --pretty-print
  href: "/docs/cli/get-all-pretty-print/"
command: dotenvx get
global_options: true
---

```console
$ dx get HELLO
World
```
{: copy="dx get HELLO"}

Select multiple keys by separating them with spaces, or quote glob patterns to keep your shell from expanding them:

```console
$ dx get HELLO PORT
```
{: copy="dx get HELLO PORT"}

```console
$ dx get 'PUBLIC*' 'VITE_*'
```
{: copy="dx get 'PUBLIC*' 'VITE_*'"}

Try each example in a separate, empty directory using a POSIX shell. All values below are sample data.

## Select keys and glob patterns

One exact key prints its value. Select several keys by name or quote a glob to match names without expanding filenames in your shell.

```console
$ printf '%s\n' 'PUBLIC_HOST=localhost' 'PUBLIC_PORT=3000' 'MODE=dev' > .env
$ dx get MODE
dev
$ dx get 'PUBLIC_*'
{"PUBLIC_HOST":"localhost","PUBLIC_PORT":"3000"}
```
{: copy="printf '%s\n' 'PUBLIC_HOST=localhost' 'PUBLIC_PORT=3000' 'MODE=dev' > .env
dx get MODE
dx get 'PUBLIC_*'"}

## `--file` (-f)

Choose an env file instead of the default `.env`. List multiple paths in priority order, separated by commas. The first file defining a key wins unless you enable overload.

```console
$ echo 'HELLO=World' > .env
$ echo 'HELLO=production' > .env.production
$ dx get HELLO -f .env.production,.env
production
```
{: copy="echo 'HELLO=World' > .env
echo 'HELLO=production' > .env.production
dx get HELLO -f .env.production,.env"}

## File directories

Pass a directory to load its `.env`. This reads the root file from a nested workspace.

```console
$ echo 'HELLO=World' > .env
$ mkdir -p apps/web
$ (cd apps/web && dx get HELLO -f ../..)
World
```
{: copy="echo 'HELLO=World' > .env
mkdir -p apps/web
(cd apps/web && dx get HELLO -f ../..)"}

## `--keys-file` (-fk)

Read an encrypted value using a separate key file. By default Dotenvx looks for `.env.keys` beside the env file.

```console
$ echo 'HELLO=World' > .env
$ dx encrypt --custody env-keys
$ mkdir -p private
$ mv .env.keys private/.env.keys
$ dx get HELLO -fk private/.env.keys
World
```
{: copy="echo 'HELLO=World' > .env
dx encrypt --custody env-keys
mkdir -p private
mv .env.keys private/.env.keys
dx get HELLO -fk private/.env.keys"}

## `--env` (-e)

Pass an assignment directly. Quote the entire assignment to preserve spaces.

```console
$ echo 'HELLO=World' > .env
$ dx get GREETING -e 'GREETING=Hello World'
Hello World
```
{: copy="echo 'HELLO=World' > .env
dx get GREETING -e 'GREETING=Hello World'"}

## `--overload` (-o)

An inherited environment variable normally wins. Enable overload to return the value from the selected file instead.

```console
$ echo 'HELLO=World' > .env
$ HELLO=host dx get HELLO
host
$ HELLO=host dx get HELLO --overload
World
```
{: copy="echo 'HELLO=World' > .env
HELLO=host dx get HELLO
HELLO=host dx get HELLO --overload"}

## `--strict`

Exit with status 1 on a loading error. Here the requested file does not exist.

```console
$ dx get HELLO --strict -f .env.missing
☠ [MISSING_ENV_FILE] missing file (.env.missing). fix: [https://github.com/dotenvx/dotenvx/issues/484]
```
{: copy="dx get HELLO --strict -f .env.missing"}

## `--ignore`

Ignore a specific error code when loading. Here an inline assignment supplies the requested value even though the optional file is missing.

```console
$ dx get HELLO -e HELLO=fallback -f .env.missing --ignore=MISSING_ENV_FILE
fallback
```
{: copy="dx get HELLO -e HELLO=fallback -f .env.missing --ignore=MISSING_ENV_FILE"}

## `--convention`

Load files according to `nextjs` or `flow` conventions. Here the Next.js development-local value takes precedence over the shared default.

```console
$ echo 'HELLO=World' > .env
$ echo 'HELLO=local' > .env.development.local
$ NODE_ENV=development dx get HELLO --convention=nextjs
local
```
{: copy="echo 'HELLO=World' > .env
echo 'HELLO=local' > .env.development.local
NODE_ENV=development dx get HELLO --convention=nextjs"}

## `--all` (-a)

Include machine environment variables as well as loaded values. This example starts with an empty process environment and adds just one machine variable so the output stays small.

```console
$ echo 'HELLO=World' > .env
$ env -i REGION=west "$(command -v dotenvx)" get --all
{"HELLO":"World","REGION":"west"}
```
{: copy="echo 'HELLO=World' > .env
env -i REGION=west \"$(command -v dotenvx)\" get --all"}

## `--pretty-print` (-pp)

Indent JSON for readability. Combine it with `--all` to include inherited variables.

```console
$ echo 'HELLO=World' > .env
$ env -i REGION=west "$(command -v dotenvx)" get --all --pretty-print
{
  "HELLO": "World",
  "REGION": "west"
}
```
{: copy="echo 'HELLO=World' > .env
env -i REGION=west \"$(command -v dotenvx)\" get --all --pretty-print"}

## `--format`

Choose `json` (the default), `shell`, `colon`, `eval`, or `eval-export`. Colon output separates each name from its value with a colon.

```console
$ printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
$ dx get --format colon
HELLO:World PORT:3000
```
{: copy="printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
dx get --format colon"}

## JSON output

Read the whole file as a JSON object by omitting the key.

```console
$ printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
$ dx get --format json
{"HELLO":"World","PORT":"3000"}
```
{: copy="printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
dx get --format json"}

## `shell` output

Print shell-style assignments for the selected values.

```console
$ printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
$ dx get --format shell
HELLO=World PORT=3000
```
{: copy="printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
dx get --format shell"}

## `eval` output

Produce quoted assignments for shell evaluation.

```console
$ printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
$ dx get --format eval
HELLO='World'
PORT='3000'
```
{: copy="printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
dx get --format eval"}

## `eval-export` output

Produce quoted export statements so a shell can pass the variables to child processes.

```console
$ printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
$ dx get --format eval-export
export HELLO='World'
export PORT='3000'
```
{: copy="printf '%s\n' 'HELLO=World' 'PORT=3000' > .env
dx get --format eval-export"}

## `--exec`
{: #exec}

Run `$(...)` command substitution in env values. It is off by default in Dotenvx 3.0, so the value prints as text with an `EXEC_DISABLED` warning.

```console
$ echo 'NAME="$(printf demo)"' > .env
$ dx get NAME
⚠ [EXEC_DISABLED] NAME contains $(...) and was loaded as text. fix: [add exec = true to Dotenv.toml or pass --exec]
$(printf demo)
$ dx get NAME --exec
demo
```
{: copy="echo 'NAME=\"$(printf demo)\"' > .env
dx get NAME
dx get NAME --exec"}

`DOTENV_EXEC=true` and `exec = true` in `Dotenv.toml` turn it on too. `--no-exec` turns it off. `--no-expand` loads `${VAR}` references as text. See [run `--exec`](/docs/cli/run/#exec).

## `--token` (Armor)

The [Armor token option](/docs/cli/get-token/) supplies a token. With `DOTENVX_ARMOR_TOKEN` already configured:

```console
$ dx get HELLO --token "$DOTENVX_ARMOR_TOKEN"
```
{: copy="dx get HELLO --token \"$DOTENVX_ARMOR_TOKEN\""}

## `--quiet` (-q)

Suppress informational diagnostics.

```console
$ echo 'HELLO=World' > .env
$ dx --quiet get HELLO
World
```
{: copy="echo 'HELLO=World' > .env
dx --quiet get HELLO"}

## `--verbose` (-v)

Show loading details on stderr.

```console
$ echo 'HELLO=World' > .env
$ dx --verbose get HELLO
```
{: copy="echo 'HELLO=World' > .env
dx --verbose get HELLO"}

## `--debug` (-d)

Show diagnostic details on stderr.

```console
$ echo 'HELLO=World' > .env
$ dx --debug get HELLO
```
{: copy="echo 'HELLO=World' > .env
dx --debug get HELLO"}

## `--log-level` (-l)

Select `error`, `warn`, `info`, `verbose`, or `debug`. At `warn`, routine informational messages are suppressed.

```console
$ echo 'HELLO=World' > .env
$ dx --log-level warn get HELLO
World
```
{: copy="echo 'HELLO=World' > .env
dx --log-level warn get HELLO"}

## `--help` (-h)

List the arguments and flags available in your installed build.

```console
$ dx get --help
```
{: copy="dx get --help"}
