---
doc_type: cli
permalink: "/docs/cli/armor/settings-on/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
title: armor settings on
command: dotenvx armor settings on
description: Turn Armor on.
global_options: true
---

Turn Armor on.

```console
$ dotenvx armor settings on
```
{: copy="dotenvx armor settings on"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The examples below use the command syntax from Dotenvx 2.38.2 help. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## Check the resulting status

Enable Armor, then read its status. An on status also requires a signed-in account.

```console
$ dotenvx armor settings on
$ dotenvx armor status
```
{: copy="dotenvx armor settings on
dotenvx armor status"}
