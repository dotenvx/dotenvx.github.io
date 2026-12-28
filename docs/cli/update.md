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
$ dx update
```
{: copy="dx update"}

## Check the installed version

Run this before and after updating to see the version on your PATH. Update preserves the installed feature set.

```console
$ dx --version
```
{: copy="dx --version"}

## --hostname

Choose the service to request the update from. Replace the example URL with your service URL.

```console
$ dx update --hostname https://armor.example.com
```
{: copy="dx update --hostname https://armor.example.com"}

## Global logging options

The global flags -v (--verbose), -d (--debug), and -l (--log-level) control diagnostics. The log levels are error, warn, info, verbose, and debug. Request verbose diagnostics during an update:

```console
$ dx update --log-level verbose
```
{: copy="dx update --log-level verbose"}
