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
- title: run --exec
  href: "/docs/cli/run/#exec"
- title: run --no-exec
  href: "/docs/cli/run/#no-exec"
- title: run --no-expand
  href: "/docs/cli/run/#no-expand"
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
◈ encrypted .env (03F 90F) — private key stored in Keychain
```
{: copy="dotenvx encrypt"}

And then decrypt and inject them at runtime - just in time.

```console
$ dotenvx run -- node index.js
⟐ injected env (14) from .env (03F 90F) — private key stored in Keychain
```
{: copy="dotenvx run -- node index.js"}

This works cross-platform across plaintext and encrypted .env files.

Configure validation, storage, and redaction policies with [Dotenv.toml](/docs/dotenv-toml/).

Place Dotenvx flags before `--` and the child command and its arguments after it. The examples below use a POSIX shell in a sample directory. Unless an example shows its own file, use this `.env` and `index.js`:

```dotenv
# .env
HELLO=World
```

```javascript
// index.js
console.log('Hello ' + process.env.HELLO)
```

## `--file` (-f)

Choose the env file to load. The default is `.env`. List multiple files in priority order, separated by commas. Here `.env.local` supplies `HELLO` before Dotenvx reads `.env`. `--env-file` is an alias.

```dotenv
# .env.local
HELLO=local
```

```console
$ dotenvx run -f .env.local,.env -- node index.js
⟐ injected env (1) from .env.local; .env
Hello local
```
{: copy="dotenvx run -f .env.local,.env -- node index.js"}

## File directories

Pass a directory to `-f` to load its `.env`. For example, run the root app from a nested workspace:

```console
$ mkdir -p apps/web
$ (cd apps/web && dotenvx run -f ../.. -- node ../../index.js)
⟐ injected env (1) from ../../.env
Hello World
```
{: copy="mkdir -p apps/web
(cd apps/web && dotenvx run -f ../.. -- node ../../index.js)"}

## `--keys-file` (-fk)

By default, Dotenvx looks for `.env.keys` beside the env file. Use `-fk` to select a different key file or its directory. In this example, encrypt the sample file with `--custody env-keys`, then move the generated key file into a private directory.

```console
$ dotenvx encrypt --custody env-keys
$ mkdir -p private
$ mv .env.keys private/.env.keys
$ dotenvx run -fk private -- node index.js
```
{: copy="dotenvx encrypt --custody env-keys
mkdir -p private
mv .env.keys private/.env.keys
dotenvx run -fk private -- node index.js"}

## `--env` (-e)

Supply an assignment directly. Quote the entire assignment when the value contains spaces. The inline assignment below supplies `HELLO` before the file is loaded.

```console
$ dotenvx run -e 'HELLO=from the command' -f .env -- node index.js
⟐ injected env (1) from .env
Hello from the command
```
{: copy="dotenvx run -e 'HELLO=from the command' -f .env -- node index.js"}

## Environment Variable Precedence

An inherited value takes precedence over an env file by default. Here the shell sets `HELLO` for just this invocation:

```console
$ HELLO=host dotenvx run -- node index.js
⟐ injected env (0) from .env
Hello host
```
{: copy="HELLO=host dotenvx run -- node index.js"}

## `--overload` (-o)

Allow values from the env file to replace inherited values. Compare this result with the preceding example, using the same `.env`.

```console
$ HELLO=host dotenvx run --overload -- node index.js
⟐ injected env (1) from .env
Hello World
```
{: copy="HELLO=host dotenvx run --overload -- node index.js"}

## `--strict`

Stop before launching the child if loading fails, including when an explicitly selected env file is missing or a value cannot be decrypted. With no `.env.missing` file, this command exits with status 1.

```console
$ dotenvx run --strict -f .env.missing -- node index.js
```
{: copy="dotenvx run --strict -f .env.missing -- node index.js"}

## `--ignore`

Ignore named error codes. Here the missing file is optional and the inline assignment supplies the value. To ignore multiple codes, list them after `--ignore` before the `--` separator.

```console
$ dotenvx run -e HELLO=fallback -f .env.missing --ignore=MISSING_ENV_FILE -- node index.js
⟐ injected env (1)
Hello fallback
```
{: copy="dotenvx run -e HELLO=fallback -f .env.missing --ignore=MISSING_ENV_FILE -- node index.js"}

## `--convention`

Select a file-loading convention by name. `nextjs` and `flow` are available.

```console
$ dotenvx run --convention=nextjs -- node index.js
⟐ injected env (1) from .env
Hello World
```
{: copy="dotenvx run --convention=nextjs -- node index.js"}

## Next.js file loading

With `NODE_ENV=development`, the Next.js convention checks `.env.development.local` before `.env.local`, `.env.development`, and `.env`. Here the most specific file overrides the shared default.

```dotenv
# .env.development.local
HELLO="development local"
```

```console
$ NODE_ENV=development dotenvx run --convention=nextjs -- node index.js
⟐ injected env (1) from .env.development.local; .env
Hello development local
```
{: copy="NODE_ENV=development dotenvx run --convention=nextjs -- node index.js"}

## Flow file loading

Set `DOTENV_ENV` to select an environment with the flow convention. The production-local file takes priority when both it and `.env` define `HELLO`.

```dotenv
# .env.production.local
HELLO="production local"
```

```console
$ DOTENV_ENV=production dotenvx run --convention=flow -- node index.js
⟐ injected env (1) from .env.production.local; .env
Hello production local
```
{: copy="DOTENV_ENV=production dotenvx run --convention=flow -- node index.js"}

## `--token` (Armor)

The [Armor token option](/docs/cli/run-token/) supplies a token for retrieving armored private keys. The standalone guide shows this invocation with the token already supplied by the deployment environment.

```console
$ dotenvx run --token "$DOTENVX_ARMOR_TOKEN" -- node index.js
```
{: copy="dotenvx run --token \"$DOTENVX_ARMOR_TOKEN\" -- node index.js"}

## `--quiet` (-q)

Suppress informational diagnostics while preserving child output.

```console
$ dotenvx --quiet run -- node index.js
Hello World
```
{: copy="dotenvx --quiet run -- node index.js"}

## `--verbose` (-v)

Show which files were loaded. Diagnostics go to stderr.

```console
$ dotenvx --verbose run -- node index.js
```
{: copy="dotenvx --verbose run -- node index.js"}

## `--debug` (-d)

Show additional precedence and custody details, including the child executable.

```console
$ dotenvx --debug run -- node index.js
```
{: copy="dotenvx --debug run -- node index.js"}

## `--log-level` (-l)

Choose `error`, `warn`, `info`, `verbose`, or `debug`. At `warn`, a successful load prints the app’s greeting without an informational injection summary.

```console
$ dotenvx --log-level warn run -- node index.js
Hello World
```
{: copy="dotenvx --log-level warn run -- node index.js"}

## `--help` (-h)

Show the arguments and available options for `run` in the installed build.

```console
$ dotenvx run --help
```
{: copy="dotenvx run --help"}

## Variable Expansion

Reference one variable in another with `${NAME}`. The child receives the expanded value.

```dotenv
# .env
HOST=localhost
API_URL="https://${HOST}/api"
```

```console
$ dotenvx run -- printenv API_URL
⟐ injected env (2) from .env
https://localhost/api
```
{: copy="dotenvx run -- printenv API_URL"}

## Default Values

`${NAME:-fallback}` supplies a default when `NAME` is empty or unset. `${NAME-fallback}` uses the fallback only when the variable is unset.

```dotenv
# .env
DB_HOST=
DATABASE_HOST=${DB_HOST:-localhost}
```

```console
$ dotenvx run -- printenv DATABASE_HOST
⟐ injected env (2) from .env
localhost
```
{: copy="dotenvx run -- printenv DATABASE_HOST"}

## Alternate Values

`${NAME:+alternate}` supplies a value when `NAME` is set and nonempty. `${NAME+alternate}` also supplies it when the variable is set to an empty string.

```dotenv
# .env
NODE_ENV=production
LOG_LEVEL=${NODE_ENV:+error}
```

```console
$ dotenvx run -- printenv LOG_LEVEL
⟐ injected env (2) from .env
error
```
{: copy="dotenvx run -- printenv LOG_LEVEL"}

## Interpolation Syntax

Compare the colon and no-colon forms with an explicitly empty variable. Here `empty` and `set` are literal fallback and alternate values.

```dotenv
# .env
EMPTY=
RESULT="${EMPTY:-empty}|${EMPTY-fallback}|${EMPTY:+nonempty}|${EMPTY+set}"
```

```console
$ dotenvx run -- printenv RESULT
⟐ injected env (2) from .env
empty|||set
```
{: copy="dotenvx run -- printenv RESULT"}

## Command Substitution

Use `$(command)` inside a value to insert the command’s output. In Dotenvx 3.0 this is off by default: you opt in with `--exec`. This example constructs a local database URL with a fixed demo username.

```dotenv
# .env
DATABASE_URL="postgres://$(printf demo)@localhost/my_database"
```

```console
$ dotenvx run --exec -- printenv DATABASE_URL
⟐ injected env (1) from .env
postgres://demo@localhost/my_database
```
{: copy="dotenvx run --exec -- printenv DATABASE_URL"}

Without `--exec` the value loads as text and Dotenvx prints an `EXEC_DISABLED` warning.

```console
$ dotenvx run -- printenv DATABASE_URL
⚠ [EXEC_DISABLED] DATABASE_URL contains $(...) and was loaded as text. fix: [add exec = true to Dotenv.toml or pass --exec]
⟐ injected env (1) from .env
postgres://$(printf demo)@localhost/my_database
```
{: copy="dotenvx run -- printenv DATABASE_URL"}

## `--exec`
{: #exec}

Run `$(...)` command substitution in env values for this command. There are three ways to turn it on. Any one is enough.

| Where | Setting |
| --- | --- |
| One command | `--exec` |
| Environment | `DOTENV_EXEC=true` |
| One project | `exec = true` in `Dotenv.toml`, at the root or on one key |

```toml
# Dotenv.toml
exec = true
```

To allow it for one key only:

```toml
# Dotenv.toml
[env.DATABASE_URL]
exec = true
```

With `--strict`, `EXEC_DISABLED` is an error and the command exits `1`.

Escape a literal with `\$(`. `ESC=\$(date)` loads as the text `$(date)`, with or without `--exec`.

## `--no-exec`
{: #no-exec}

Load `$(...)` as text, even when `Dotenv.toml` or `DOTENV_EXEC` turns it on.

```console
$ dotenvx run --no-exec -- printenv DATABASE_URL
```
{: copy="dotenvx run --no-exec -- printenv DATABASE_URL"}

## `--no-expand`
{: #no-expand}

Load `${VAR}` references as text. Variable expansion is on by default. `--expand` turns it back on when `DOTENV_EXPAND=false` or `expand = false` in `Dotenv.toml` turned it off.

```console
$ dotenvx run --no-expand -- printenv DATABASE_URL
```
{: copy="dotenvx run --no-expand -- printenv DATABASE_URL"}

## Multiline

A quoted value can span literal newlines in the env file. The child receives one variable containing both lines.

```dotenv
# .env
MESSAGE="first line
second line"
```

```console
$ dotenvx run -- printenv MESSAGE
⟐ injected env (1) from .env
first line
second line
```
{: copy="dotenvx run -- printenv MESSAGE"}

## Shell Expansion

Single-quote the script passed to `sh -c` so the child shell expands `$HELLO` after injection. Double quotes around the variable inside the script preserve spaces.

```console
$ dotenvx run -- sh -c 'echo "Hello $HELLO"'
⟐ injected env (1) from .env
Hello World
```
{: copy="dotenvx run -- sh -c 'echo \"Hello $HELLO\"'"}

## Contextual Help

If a selected file is missing, the diagnostic identifies the file. Select a file that exists or create it with the intended values, then retry. This example first reproduces the error and then loads the sample file.

```console
$ dotenvx run --strict -f .env.missing -- node index.js || dotenvx run -f .env -- node index.js
```
{: copy="dotenvx run --strict -f .env.missing -- node index.js || dotenvx run -f .env -- node index.js"}

## Private keys at runtime

For the default encrypted `.env`, inject its matching `DOTENV_PRIVATE_KEY` through your host’s secret settings. The same run command works when the key is stored locally in `.env.keys`. To try the local path, encrypt the sample file with `--custody env-keys` first.

```console
$ dotenvx encrypt
$ dotenvx run -- node index.js
```
{: copy="dotenvx encrypt
dotenvx run -- node index.js"}

## Production env files

Set `DOTENV_FILE` to select `.env.production` without changing the app command. This example uses plaintext sample data. For an encrypted file, supply the matching private key through your host.

```dotenv
# .env.production
HELLO=production
```

```console
$ DOTENV_FILE=.env.production dotenvx run -- node index.js
⟐ injected env (1) from .env.production
Hello production
```
{: copy="DOTENV_FILE=.env.production dotenvx run -- node index.js"}

## CI env files

Set `DOTENV_FILE` to select `.env.ci` without changing the app command. This example uses plaintext sample data. For an encrypted file, supply the matching private key through your host.

```dotenv
# .env.ci
HELLO=ci
```

```console
$ DOTENV_FILE=.env.ci dotenvx run -- node index.js
⟐ injected env (1) from .env.ci
Hello ci
```
{: copy="DOTENV_FILE=.env.ci dotenvx run -- node index.js"}

## Combine multiple env files

List file names in `DOTENV_FILE` in priority order. Here `.env.production` supplies `HELLO` and `.env` supplies a fallback for variables missing from the first file. When files use different keys, provide the matching keys for both.

```dotenv
# .env.production
HELLO=production
```

```console
$ DOTENV_FILE=.env.production,.env dotenvx run -- node index.js
⟐ injected env (1) from .env.production; .env
Hello production
```
{: copy="DOTENV_FILE=.env.production,.env dotenvx run -- node index.js"}

## Validate with Dotenv.toml

Dotenvx checks resolved values before starting the app. With the strict policy below, an invalid `PORT` stops the command before Node starts.

```toml
# Dotenv.toml
strict = true

[env.PORT]
type = "port"
```

```console
$ PORT=not-a-port dotenvx run -- node index.js
☠ [INVALID_ENV] PORT must be a valid integer per Dotenv.toml
```
{: copy="PORT=not-a-port dotenvx run -- node index.js"}
