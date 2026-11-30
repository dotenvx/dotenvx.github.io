---
doc_type: cli
permalink: "/docs/cli/armor/settings-token/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
title: armor settings token
command: dotenvx armor settings token
description: Print your access token, masked by default.
options_title: Options
options:
- title: armor settings token --unmask
  href: "/docs/cli/armor/settings-token-unmask/"
global_options: true
---

Print your masked access token.

```console
$ dotenvx armor settings token
```
{: copy="dotenvx armor settings token"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The examples below use the command syntax from Dotenvx 2.38.2 help. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## --unmask

With --unmask the command writes the full access token to stdout. Redirecting stdout here keeps the token out of the terminal.

```console
$ dotenvx armor settings token --unmask > /dev/null
```
{: copy="dotenvx armor settings token --unmask > /dev/null"}
