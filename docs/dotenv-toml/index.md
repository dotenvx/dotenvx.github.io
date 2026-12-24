---
title: Dotenv.toml
main_title: Agents (Dotenv.toml)
main_heading_id: dotenvtoml
description: "The dotenv schema for agents—from the creator of dotenv."
hero_description: "The dotenv schema for agents—from the creator of [dotenv](https://github.com/motdotla/dotenv)."
permalink: /docs/dotenv-toml/
main_layout: single
code_highlighting: true
---

{% include v3-requirement.md %}

Create a `Dotenv.toml` file in your project root.

```toml
# Dotenv.toml
strict = true
required = true
redacted = true

[env]
DATABASE_URL = { type = "url" }
PORT = { type = "port", redacted = false }
```

Dotenvx returns the values with your policies applied.

```console
$ dotenvx get DATABASE_URL PORT
{"DATABASE_URL":"[REDACTED]","PORT":"3000"}
```
{: copy="dotenvx get DATABASE_URL PORT"}

Your agent can read the configuration requirements without access to secret values. Dotenvx validates the configuration and applies policy-based redaction to sensitive values in command output.

## Quickstart

### Create

[Install Dotenvx](/docs/install/), then start with a `.env` file.

```dotenv
# .env
PORT=3000
DATABASE_URL="postgres://localhost/myapp"
```

Create a file named `Dotenv.toml` in your project root.

```toml
# Dotenv.toml
strict = true
required = true
redacted = true

[env]
PORT = { type = "port", storage = "plaintext", redacted = false }
DATABASE_URL = { type = "url", storage = "encrypted" }
```

The root settings make both variables required and redacted by default. `PORT` overrides redaction and stays readable on disk and in output. `DATABASE_URL` is selected for encrypted storage and stays redacted in output. `strict = true` stops your command when a value-validation rule fails.

### Encrypt

```console
$ dotenvx encrypt
```
{: copy="dotenvx encrypt"}

Dotenvx encrypts `DATABASE_URL` and leaves `PORT` readable. Keep your private key separate from Git.

### Run

Dotenvx validates resolved values before running your app.

```console
$ dotenvx run -- node index.js
```
{: copy="dotenvx run -- node index.js"}

Replace `node index.js` with your app's command. Try `PORT=not-a-port` in `.env` to see strict validation stop startup. Change it back to `3000`.

```console
$ PORT=not-a-port dotenvx run -- node index.js
☠ [INVALID_ENV] PORT must be a valid integer per Dotenv.toml
```
{: copy="PORT=not-a-port dotenvx run -- node index.js"}

The app receives the real database URL. Dotenvx redacts it in matching terminal output. Commit `Dotenv.toml` alongside the encrypted `.env` file.

## Declare Variables

### Syntax and defaults

Save `Dotenv.toml` in your project root. It contains variable declarations and policy settings and is safe to commit. Keep values in your environment sources.

Dotenvx loads the first existing policy file in this order: `Dotenv.toml`, `dotenv.toml`, `Dotenvx.toml`, then `dotenvx.toml`. The previous names remain supported as fallbacks. Policies are not merged.

```toml
# Dotenv.toml
strict = true

[env.DATABASE_URL]
type = "url"
required = true
storage = "encrypted"
redacted = true

[env.PORT]
type = "port"
storage = "plaintext"
```

Declare variables as inline tables under `[env]`, or use expanded `[env.NAME]` tables. Both forms support the same policy settings. Names are case-sensitive and must match `[A-Za-z_][A-Za-z0-9_]*`. Put one assignment per line and start comments with `#`.

| Option | Default | Meaning |
| --- | --- | --- |
| `required = true` | `false` | Require a present, nonblank value. |
| `optional = true` | `true` | Allow missing or blank values. |
| `type = "port"` | `"string"` | Validate a value without converting it. |
| `enum = ["dev", "prod"]` | None | Restrict nonblank values to the listed choices. |
| `min = 1` | None | Inclusive numeric lower bound or string minimum length. |
| `max = 32` | None | Inclusive numeric upper bound or string maximum length. |
| `storage = "encrypted"` | `"any"` | Choose encrypted, plaintext, or unrestricted storage. |
| `redacted = true` | `false` | Hide matching values in output. `redact` is an alias in variable tables. |
| `strict = true` | `false` | Stop the command when a configured validation rule fails. |

Root settings supply defaults.

```toml
strict = true
required = true
redacted = true
storage = "encrypted"

[env.DATABASE_URL]
type = "url"

[env.PORT]
type = "port"
storage = "plaintext"
redacted = false
```

Individual declarations override defaults. Use either `required` or `optional` on one declaration, never both. `optional = false` means `required = true`. Optional values are still validated when supplied.



Put global settings before the first table. Use ordinary TOML tables and assignments to define the policy.

### Declarations

Save the file as `Dotenv.toml` in your project directory. It contains variable declarations and policy settings. Values stay in `.env` or your other environment sources.

Declare each variable as a table such as `[env.DATABASE_URL]`. Variable names are case-sensitive and must match `[A-Za-z_][A-Za-z0-9_]*`. Comments begin with `#`.

```toml
# Dotenv.toml
strict = true

[env.DATABASE_URL]
type = "url"
required = true
storage = "encrypted"
redacted = true

[env.SENTRY_DSN]
optional = true
```

Variables are optional by default. The default type is `"string"`, storage is `"any"`, and redaction is off. Set policy options explicitly or use root settings to change the defaults.

Put each setting on its own line within the table.

```toml
[env.PORT]
type = "port"
storage = "plaintext"
redacted = false
```

### Required

Variables are optional by default. Set `required = true` at the root to require nonblank values for all declarations by default.

```toml
strict = true

[env.API_KEY]
required = true
```

Use either `required` or [`optional`](/docs/dotenv-toml/#optional) in a declaration, never both. `optional = false` is equivalent to `required = true`.

### Optional

`required = true` requires a value that is present and not blank. `optional = true` allows missing or blank values. When an optional value is supplied, its other validation constraints still apply.

Use either `required` or `optional` in a declaration, never both. `optional = false` is equivalent to `required = true`.

```toml
[env.SENTRY_DSN]
optional = true
```

The default is `optional = true`, unless a root or file-level `required` setting overrides it.

## Validate Values

### Types

Types validate values without converting them: environment values remain strings. The default type is `"string"`.

| Type | Accepted values |
| --- | --- |
| `string` | A string. |
| `integer` | A signed or unsigned whole number, such as `42` or `-1`. |
| `boolean` | Exactly `true`, `false`, `1`, or `0`. |
| `port` | An integer from `0` through `65535`. |
| `url` | A URL with a scheme, including database URLs such as `postgres://localhost/app`. |
| `email` | An email address with a valid local part and DNS-style domain. |
| `ip` | An IPv4 or IPv6 address. |

```toml
[env.PORT]
type = "port"
storage = "plaintext"

[env.DATABASE_URL]
type = "url"
```

Storage defaults to `"any"` and redaction is off. Set `storage = "encrypted"` and `redacted = true` for secrets. Integer and port types support inclusive `min` and `max` bounds; string bounds apply to length.

### Choices

`enum` is a nonempty array of quoted strings or integers. Values must match one of the choices. Integer and port choices compare numerically. Other choices compare exactly. When combined with a type, every choice must satisfy that type.

Use TOML array syntax for choices. A multiline array can end with a trailing comma.

```toml
[env.NODE_ENV]
enum = ["development", "test", "production"]
```

No choices are imposed by default.

### Minimum

`min` and `max` are inclusive numeric bounds for `type = "integer"` or `type = "port"`, and length bounds for `type = "string"`. The minimum cannot exceed the maximum. Port bounds are clamped to `0`–`65535`.

```toml
[env.WORKERS]
type = "integer"
min = 1
```

There is no default lower bound for integers. Ports have a minimum of `0` and a maximum of `65535`. String length bounds must be nonnegative.

### Maximum

`min` and `max` are inclusive numeric bounds for `type = "integer"` or `type = "port"`, and length bounds for `type = "string"`. The minimum cannot exceed the maximum. Port bounds are clamped to `0`–`65535`.

```toml
[env.WORKERS]
type = "integer"
max = 32
```

There is no default upper bound for integers. Ports have a minimum of `0` and a maximum of `65535`.

### Validation and errors

`strict = true` stops `dotenvx run` on value-validation failures. The default, `strict = false`, reports warnings. CLI `--strict` also stops on loading errors.

Invalid syntax or settings report `MALFORMED_DOTENVX_TOML`. Value-validation failures report `INVALID_ENV`. Storage validation through primitives reports `INVALID_STORAGE`.

Duplicate declarations in a scope, duplicate options, duplicate normalized file tables, conflicting `required` and `optional` options, and unknown options are errors.

### Strictness

Use `strict = true` to stop your command when a configured value-validation rule fails. The default is `strict = false`, which reports warnings.

```toml
strict = true

[env.DATABASE_URL]
type = "url"
required = true
```

Set strictness at the root, in a file table, or for an individual variable. Configure required values and storage policies separately. CLI `--strict` also stops on loading errors.

## <span id="redaction">Redact Secrets</span>
{: #redact-secrets}

`redacted = true` marks a value for output redaction. Your app receives the real value while matching terminal output shows `[REDACTED]`. Redaction is off by default. `redact` is an alias.

```toml
[env.DATABASE_URL]
required = true
redacted = true

[env.PORT]
type = "port"
storage = "plaintext"
redacted = false
```

Set `redacted = true` at the root to apply redaction by default. A variable table can override that setting. Dotenvx applies the redaction policy when running your app.

Configure storage and redaction independently.

Undeclared variables use the root defaults. Public-key metadata stays visible in output. The `redact` alias applies in variable tables.

## Encryption

Use `storage = "encrypted"` for secret values and `storage = "plaintext"` for values that should stay readable. The default is `"any"`.

```toml
strict = true
storage = "encrypted"

[env.API_KEY]
required = true

[env.PORT]
type = "port"
storage = "plaintext"
```

The root `storage` setting supplies the default. Variable and file tables can override it. Run `dotenvx encrypt` to apply the storage policy to your `.env` file. At startup, `dotenvx run` validates resolved values.

Storage and redaction policies are independent. Use `redacted = true` to hide sensitive values in output. Keep private keys separate from Git.

## Command substitution and expansion

`$(...)` command substitution is off by default. Turn it on for a project with `exec = true`, or for one variable.

```toml
exec = true

[env.GIT_SHA]
exec = true
```

Without it, a value containing `$(...)` loads as text with an `EXEC_DISABLED` warning. With `strict = true` that warning is an error. `--exec` and `DOTENV_EXEC=true` turn it on for one command; `--no-exec` turns it off. See [run `--exec`](/docs/cli/run/#exec).

`${VAR}` expansion is on by default. Use `expand = false`, at the root or on one variable, to load references as text.

## Telemetry

Add `telemetry = false` at the root to opt this project out of anonymous telemetry. See [`dotenvx telemetry`](/docs/cli/telemetry/).

## File overrides

Use `[files.".env.production"]` for file-wide settings and `[files.".env.production".env.NAME]` for individual variables. These settings inherit the root policy and apply when that file is selected.

```toml
[env.NODE_ENV]
enum = ["development", "test", "production"]

[env.SENTRY_DSN]
optional = true

[files.".env.production"]
strict = true

[files.".env.production".env.NODE_ENV]
enum = ["production"]

[files.".env.production".env.SENTRY_DSN]
required = true
```

Use literal filenames relative to your project. An override changes only the options it specifies and can introduce a variable that applies only to that file.

When multiple selected files have overrides, earlier files in the selected list take precedence for explicitly specified options. Unspecified options inherit the root policy. File blocks can set `strict`, `required`, and `storage` defaults.

## Profiles

The policy format can name combinations of environment files.

```toml
profiles.production = [".env.production", ".env"]
```

Profiles contain exact filenames. Profile names must be nonempty and unique. Select these files from the CLI with `dotenvx run -f .env.production -f .env -- node index.js`.

## Commands

Create `Dotenv.toml` in your project root, then encrypt and run your app.

```console
$ dotenvx encrypt
$ dotenvx run -- node index.js
```
{: copy="dotenvx encrypt
dotenvx run -- node index.js"}

Use `-f` to select a specific environment file and apply its [file overrides](/docs/dotenv-toml/#file-overrides).

```console
$ dotenvx encrypt -f .env.production
$ dotenvx run -f .env.production -- node index.js
```
{: copy="dotenvx encrypt -f .env.production
dotenvx run -f .env.production -- node index.js"}

Dotenvx validates resolved values before starting the command. With `strict = true`, validation failures stop startup.
