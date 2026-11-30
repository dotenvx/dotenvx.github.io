---
doc_type: cli
permalink: "/docs/cli/armor/settings-path/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
title: armor settings path
command: dotenvx armor settings path
description: Print the settings file path.
global_options: true
---

Print the settings file path.

```console
$ dotenvx armor settings path
```
{: copy="dotenvx armor settings path"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The examples below use the command syntax from Dotenvx 2.38.2 help. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## Locate the settings directory

Pass the reported settings file path to dirname to print its parent directory.

```console
$ dirname "$(dotenvx armor settings path)"
```
{: copy="dirname \"$(dotenvx armor settings path)\""}
