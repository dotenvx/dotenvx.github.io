---
doc_type: cli
title: uninstall
description: Remove the installed Dotenvx executable.
permalink: "/docs/cli/uninstall/"
command: dotenvx uninstall
global_options: true
---

Remove the installed Dotenvx executable.

```console
$ dotenvx uninstall
```
{: copy="dotenvx uninstall"}

## Check which executable is on your PATH

In a POSIX shell, inspect the path before running the uninstall command shown in Usage. Core RC6 lists no uninstall-specific flags.

```console
$ command -v dotenvx
```
{: copy="command -v dotenvx"}

## Global logging options

The global flags -v (--verbose), -d (--debug), and -l (--log-level) control diagnostics. The log levels are error, warn, info, verbose, and debug. To request verbose diagnostics while removing the executable, run:

```console
$ dotenvx uninstall --log-level verbose
```
{: copy="dotenvx uninstall --log-level verbose"}
