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

## Identify the account

Read the configured username before working with a team. To capture it for a script, assign the output to a shell variable.

```console
$ armor_user=$(dotenvx armor settings username)
```
{: copy="armor_user=$(dotenvx armor settings username)"}
