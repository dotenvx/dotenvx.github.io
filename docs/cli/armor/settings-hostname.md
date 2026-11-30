---
doc_type: cli
permalink: "/docs/cli/armor/settings-hostname/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
title: armor settings hostname
command: dotenvx armor settings hostname
description: Print the configured Armor hostname.
global_options: true
---

Print the Armor hostname.

```console
$ dotenvx armor settings hostname
```
{: copy="dotenvx armor settings hostname"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The examples below use the command syntax from Dotenvx 2.38.2 help. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## Inspect the service address

Read the configured hostname before choosing a service for login or logout.

```console
$ armor_host=$(dotenvx armor settings hostname)
```
{: copy="armor_host=$(dotenvx armor settings hostname)"}
