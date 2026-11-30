---
doc_type: cli
title: logout
eyebrow: dotenvx armor
eyebrow_href: "/docs/cli/armor/introduction/"
description: Log out of Dotenvx Armor.
permalink: "/docs/cli/armor/logout/"
redirect_from:
- "/docs/advanced/armor-logout"
- "/docs/advanced/armor-logout/"
- "/docs/ref/cli/armor/logout"
- "/docs/ref/cli/armor/logout/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Armor
  href: "/docs/cli/armor/introduction/"
command: dotenvx armor logout
global_options: true
options:
- title: armor logout --hostname
  href: "/docs/cli/armor-logout-hostname/"
---
```console
$ dotenvx armor logout
```
{: copy="dotenvx armor logout"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The examples below use the command syntax from Dotenvx 2.38.2 help. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## --hostname

Sign out of the Armor service at a specific URL. Replace the example address with your configured service.

```console
$ dotenvx armor logout --hostname https://armor.example.com
```
{: copy="dotenvx armor logout --hostname https://armor.example.com"}
