---
doc_type: cli
title: armor open
eyebrow: dotenvx armor
eyebrow_href: "/docs/cli/armor/introduction/"
description: Open an armored key in the browser.
permalink: "/docs/cli/armor/open/"
redirect_from:
- "/docs/ref/cli/armor/open/"
- "/docs/ref/cli/armor/open"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Armor
  href: "/docs/cli/armor/introduction/"
video: cli-armor-open
command: dotenvx armor open
options_title: Options
options:
- title: armor open --file
  href: "/docs/cli/armor/open-f/"
global_options: true
---

Open an armored key in your browser.

```console
$ dotenvx armor open
```
{: copy="dotenvx armor open"}

## --file (-f)

Open the matching armored key in your browser for a particular env file. This example selects the production env file.

```console
$ dotenvx armor open -f .env.production
```
{: copy="dotenvx armor open -f .env.production"}
