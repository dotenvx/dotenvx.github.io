---
doc_type: cli
title: armor list
description: List stored project keys.
permalink: "/docs/cli/armor/list/"
command: dotenvx armor list
eyebrow: dotenvx armor
eyebrow_href: "/docs/cli/armor/introduction/"
global_options: true
options:
- title: armor list --pretty-print
  href: "/docs/cli/armor/list-pretty-print/"
- title: armor list --token
  href: "/docs/cli/armor/list-token/"
---

List stored project keys.

```console
$ dotenvx armor list
```
{: copy="dotenvx armor list"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

These examples follow the published Armor option references. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## --pretty-print

Format the JSON for inspection.

```console
$ dotenvx armor list --pretty-print
```
{: copy="dotenvx armor list --pretty-print"}

## --token

Use an access token for this request. The example token is a placeholder.

```console
$ dotenvx armor list --token example-token
```
{: copy="dotenvx armor list --token example-token"}
