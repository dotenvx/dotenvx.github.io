---
doc_type: cli
title: status
eyebrow: dotenvx armor
eyebrow_href: "/docs/cli/armor/introduction/"
description: Print Armor status.
permalink: "/docs/cli/armor/status/"
redirect_from:
- "/docs/ref/cli/armor/status/"
- "/docs/ref/cli/armor/status"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Armor
  href: "/docs/cli/armor/introduction/"
command: dotenvx armor status
global_options: true
---

```console
$ dotenvx armor status
on
```
{: copy="dotenvx armor status"}

The command prints `on` when you are logged in and Armor is enabled. Otherwise, it prints `off`.

## Check whether Armor is enabled

In a shell script, test for the documented on status before continuing.

```console
$ dotenvx armor status | grep -qx on && echo 'Armor is enabled'
```
{: copy="dotenvx armor status | grep -qx on && echo 'Armor is enabled'"}
