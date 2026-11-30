---
doc_type: cli
title: update
description: Update Dotenvx while preserving the installed build features.
permalink: "/docs/cli/update/"
command: dotenvx update
global_options: true
options:
- title: update --hostname
  href: "/docs/cli/update-hostname/"
---

```console
$ dotenvx update
```
{: copy="dotenvx update"}

## Check the installed version

Run this before and after updating to see the version on your PATH. Update preserves the installed feature set.

```console
$ dotenvx --version
```
{: copy="dotenvx --version"}

## --hostname

Choose the service to request the update from. Replace the example URL with your service URL.

```console
$ dotenvx update --hostname https://armor.example.com
```
{: copy="dotenvx update --hostname https://armor.example.com"}

## Global logging options

The global flags -v (--verbose), -d (--debug), and -l (--log-level) control diagnostics. The log levels are error, warn, info, verbose, and debug. Request verbose diagnostics during an update:

```console
$ dotenvx update --log-level verbose
```
{: copy="dotenvx update --log-level verbose"}
