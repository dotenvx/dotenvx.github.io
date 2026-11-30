---
doc_type: cli
title: Run
description: Inject environment variables into a child process.
permalink: "/docs/cli/run/"
redirect_from:
- "/docs/ref/cli/run/"
- "/docs/ref/cli/run"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Options
options:
- title: run --file
  href: "/docs/cli/run-f/"
- title: run --keys-file
  href: "/docs/cli/run-fk/"
- title: run --env
  href: "/docs/cli/run-env/"
- title: run --overload
  href: "/docs/cli/run-overload/"
- title: run --strict
  href: "/docs/cli/run-strict/"
- title: run --ignore
  href: "/docs/cli/run-ignore/"
- title: run --convention
  href: "/docs/cli/run-convention/"
- title: run --token
  href: "/docs/cli/run-token/"
- title: run - Variable Expansion
  href: "/docs/cli/run-variable-expansion/"
- title: run - Default Values
  href: "/docs/cli/run-default-values/"
- title: run - Alternate Values
  href: "/docs/cli/run-alternate-values/"
- title: run - Interpolation Syntax Summary (Variable Expansion, Default/Alternate
    Values)
  href: "/docs/cli/run-interpolation-syntax-summary/"
- title: run - Command Substitution
  href: "/docs/cli/run-command-substitution/"
- title: run - Shell Expansion
  href: "/docs/cli/run-shell-expansion/"
- title: run - Multiline
  href: "/docs/cli/run-multiline/"
- title: run - Contextual Help
  href: "/docs/cli/run-contextual-help/"
- title: run -f
  href: "/docs/cli/run-f/"
- title: run -f directory
  href: "/docs/cli/run-f-directory/"
- title: run - Environment Variable Precedence
  href: "/docs/cli/run-environment-variable-precedence/"
- title: DOTENV_PRIVATE_KEY=key run
  href: "/docs/cli/run-dotenv-private-key/"
- title: DOTENV_FILE=.env.production run
  href: "/docs/cli/run-dotenv-private-key-production/"
- title: DOTENV_FILE=.env.ci run
  href: "/docs/cli/run-dotenv-private-key-ci/"
- title: DOTENV_FILE=.env.production,.env run - Combine Multiple
  href: "/docs/cli/run-dotenv-private-key-multiple/"
- title: run with a Dotenv.toml
  href: "/docs/cli/run-validate/"
- title: run --convention=nextjs
  href: "/docs/cli/run-convention-nextjs/"
- title: DOTENV_ENV=production run --convention=flow
  href: "/docs/cli/run-convention-flow-dotenv-env/"
command: dotenvx run
global_options: true
---

Given you have an app with environment variables:

```javascript
console.log(`Hello ${process.env.HELLO}`)
```

Encrypt your .env file. Your secrets stay safely encrypted at rest.

```console
$ dotenvx encrypt
◈ encrypted (.env)
```
{: copy="dotenvx encrypt"}

And then decrypt and inject them at runtime - just in time.

```console
$ dotenvx run -- node index.js
⟐ injected env (14) from .env
```
{: copy="dotenvx run -- node index.js"}

This works cross-platform across plaintext and encrypted .env files.

Configure validation, storage, and redaction policies with [Dotenv.toml](/docs/dotenv-toml/).

## Run flags

Use `dotenvx run [options] -- command [args...]`. Put Dotenvx flags before `--` and the child process’s arguments after it. With no file option, Dotenvx loads `.env` from the current directory. Use `dotenvx run --help` (or `-h`) to see the options in your installed build.

| Flag | Behavior |
| --- | --- |
| `-f`, `--file <path>` | Select an env file. Pass a comma-separated list to load multiple files in order. A directory selects the `.env` inside it. `--env-file` is an alias. |
| `-fk`, `--keys-file <path>` | Select the private-key file. By default Dotenvx looks for `.env.keys` beside the env file. A directory selects its `.env.keys`. `--env-keys-file` is an alias. |
| `-e`, `--env 'KEY=value'` | Supply an assignment directly. Quote the assignment if its value contains spaces. |
| `-o`, `--overload` | Allow loaded values to override existing environment variables. By default the inherited environment wins, and the first file defining a variable takes precedence over later files. |
| `--strict` | Exit with status 1 on loading errors, such as a missing env file or a decryption failure. |
| `--ignore <codes>...` | Ignore specified error codes. For example, `--ignore=MISSING_ENV_FILE` allows a missing file. |
| `--convention <name>` | Select a file-loading convention. Supported names are `nextjs` and `flow`. |

The [Armor token option](/docs/cli/run-token/) documents `--token` for armored private keys. The 3.0.0-rc2 Core build rejects that flag.

## Logging flags

| Flag | Behavior |
| --- | --- |
| `-q`, `--quiet` | Suppress informational diagnostics. The child process can still write output. |
| `-v`, `--verbose` | Show loading details. |
| `-d`, `--debug` | Show loading and precedence details. |
| `-l`, `--log-level <level>` | Set the level to `error`, `warn`, `info`, `verbose`, or `debug`. |

## Examples

### Load an override file before shared defaults

If both files define `HELLO`, `.env.local` supplies its value unless the shell already set it.

```console
$ dotenvx run -f .env.local,.env -- node index.js
```
{: copy="dotenvx run -f .env.local,.env -- node index.js"}

From a workspace two directories below the project root, load the workspace’s `.env` and the root’s `.env.keys`:

```console
$ dotenvx run -f . -fk ../.. -- node index.js
```
{: copy="dotenvx run -f . -fk ../.. -- node index.js"}

### Select a deployment environment

Set `DOTENV_FILE` to `.env.ci` or `.env.production` and supply its matching private key through your deployment environment. `DOTENV_FILE` also accepts a comma-separated list. To use the flow convention instead, select the environment with `DOTENV_ENV`:

```console
$ DOTENV_FILE=.env.production dotenvx run -- node index.js
$ DOTENV_ENV=production dotenvx run --convention=flow -- node index.js
```
{: copy="DOTENV_FILE=.env.production dotenvx run -- node index.js
DOTENV_ENV=production dotenvx run --convention=flow -- node index.js"}

### Expand values and preserve multiline strings

Inside an env file, `${NAME}` expands a variable, `${NAME:-fallback}` supplies a default when it is unset or empty, and `${NAME:+alternate}` supplies an alternate when it is set and nonempty. Omit the colon to test only whether the variable is set. Double quotes can span lines, and `$(command)` performs command substitution.

```dotenv
HOST=localhost
API_URL="https://${HOST}:${PORT:-3000}"
GREETING="Hello $(whoami)"
MESSAGE="first line
second line"
```

To expand a variable in the child shell after injection, pass a single-quoted script to `sh -c`. With `.env` defining `HELLO`, the child shell prints its value:

```console
$ dotenvx run -- sh -c 'echo "$HELLO"'
```
{: copy="dotenvx run -- sh -c 'echo \"$HELLO\"'"}

### Validate before starting the app

Declare your variables and validation rules in `Dotenv.toml`. With `strict = true` in the policy, a value that fails validation stops startup. For example, if `PORT` has type `port`, this command exits before Node starts:

```console
$ PORT=not-a-port dotenvx run -- node index.js
☠ [INVALID_ENV] PORT must be a valid integer per Dotenv.toml
```
{: copy="PORT=not-a-port dotenvx run -- node index.js"}
