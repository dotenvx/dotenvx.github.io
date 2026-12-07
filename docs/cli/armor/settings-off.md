---
doc_type: cli
permalink: "/docs/cli/armor/settings-off/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
title: armor settings off
command: dotenvx armor settings off
description: Turn Armor off.
global_options: true
---

Turn Armor off.

```console
$ dotenvx armor settings off
```
{: copy="dotenvx armor settings off"}

## Check the resulting status

Disable Armor, then read its status. An on status also requires a signed-in account.

```console
$ dotenvx armor settings off
$ dotenvx armor status
```
{: copy="dotenvx armor settings off
dotenvx armor status"}
