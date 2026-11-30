---
doc_type: cli
permalink: "/docs/cli/armor/settings-username/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
title: armor settings username
command: dotenvx armor settings username
description: Print your username.
global_options: true
---

Print your username.

```console
$ dotenvx armor settings username
```
{: copy="dotenvx armor settings username"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The examples below use the command syntax from Dotenvx 2.38.2 help. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## Identify the account

Read the configured username before working with a team. To capture it for a script, assign the output to a shell variable.

```console
$ armor_user=$(dotenvx armor settings username)
```
{: copy="armor_user=$(dotenvx armor settings username)"}
