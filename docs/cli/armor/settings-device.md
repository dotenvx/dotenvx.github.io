---
doc_type: cli
permalink: "/docs/cli/armor/settings-device/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
title: armor settings device
command: dotenvx armor settings device
description: Print your device public key, masked by default.
options_title: Options
options:
- title: armor settings device --unmask
  href: "/docs/cli/armor/settings-device-unmask/"
global_options: true
---

Print your masked device public key.

```console
$ dotenvx armor settings device
```
{: copy="dotenvx armor settings device"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The examples below use the command syntax from Dotenvx 2.38.2 help. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## --unmask

Print the complete device public key when you need to identify this device. Default output masks the key.

```console
$ dotenvx armor settings device --unmask
```
{: copy="dotenvx armor settings device --unmask"}
