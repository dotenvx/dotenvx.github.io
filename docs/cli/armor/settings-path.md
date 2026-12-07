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

## Locate the settings directory

Pass the reported settings file path to dirname to print its parent directory.

```console
$ dirname "$(dotenvx armor settings path)"
```
{: copy="dirname \"$(dotenvx armor settings path)\""}
