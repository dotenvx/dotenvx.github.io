---
doc_type: cli
title: native list
description: List stored project keys.
permalink: "/docs/cli/native/list/"
command: dotenvx native list
eyebrow: dotenvx native
eyebrow_href: "/docs/cli/native/"
global_options: true
options:
- title: native list --pretty-print
  href: "/docs/cli/native/list-pretty-print/"
---

List stored project keys.

```console
$ dotenvx native list
```
{: copy="dotenvx native list"}

Requires the native build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

These examples use the syntax documented for the feature-enabled build.

## --pretty-print

Indent the JSON listing to inspect the stored project keys.

```console
$ dotenvx native list --pretty-print
```
{: copy="dotenvx native list --pretty-print"}
