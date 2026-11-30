---
doc_type: cli
title: bitwarden list
description: List stored project keys.
permalink: "/docs/cli/bitwarden/list/"
command: dotenvx bitwarden list
eyebrow: dotenvx bitwarden
eyebrow_href: "/docs/cli/bitwarden/"
global_options: true
options:
- title: bitwarden list --pretty-print
  href: "/docs/cli/bitwarden/list-pretty-print/"
---

List stored project keys.

```console
$ dotenvx bitwarden list
```
{: copy="dotenvx bitwarden list"}

Requires the bitwarden build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

These examples use the syntax documented for the feature-enabled build.

## --pretty-print

Indent the JSON listing to inspect the stored project keys.

```console
$ dotenvx bitwarden list --pretty-print
```
{: copy="dotenvx bitwarden list --pretty-print"}
