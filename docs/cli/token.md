---
doc_type: cli
title: token
description: Print your saved access token, masked by default.
permalink: "/docs/cli/token/"
command: dotenvx token
global_options: true
options:
- title: token --unmask
  href: "/docs/cli/token-unmask/"
---

Print your saved access token, masked by default.

```console
$ dx token
```
{: copy="dx token"}

## Check for a saved token

Output is masked by default. To check availability in a script, discard stdout and use the exit status. With no saved token, RC8 exits with status 1.

```console
$ dx token > /dev/null && echo 'Saved token available'
```
{: copy="dx token > /dev/null && echo 'Saved token available'"}

## --unmask

Return the full token. Pass it directly to a trusted consumer that reads standard input. This example discards it so the value stays out of the terminal and logs.

```console
$ dx token --unmask > /dev/null
```
{: copy="dx token --unmask > /dev/null"}

## Global logging options

The global flags -v (--verbose), -d (--debug), and -l (--log-level) control diagnostics. The log levels are error, warn, info, verbose, and debug. Output masking is controlled separately by --unmask.

```console
$ dx token --help
```
{: copy="dx token --help"}
