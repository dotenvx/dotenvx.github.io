---
doc_type: cli
title: 1password list
description: List stored project keys.
permalink: "/docs/cli/1password/list/"
command: dotenvx 1password list
eyebrow: dotenvx 1password
eyebrow_href: "/docs/cli/1password/"
global_options: true
options:
- title: 1password list --pretty-print
  href: "/docs/cli/1password/list-pretty-print/"
---

List stored project keys.

```console
$ dotenvx 1password list
```
{: copy="dotenvx 1password list"}

Requires the 1password build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

These examples use the syntax documented for the 1Password-enabled build.

## --pretty-print

Indent the JSON listing to inspect the stored project keys.

```console
$ dotenvx 1password list --pretty-print
```
{: copy="dotenvx 1password list --pretty-print"}
