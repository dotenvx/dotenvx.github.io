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
$ dotenvx token
```
{: copy="dotenvx token"}

## Check for a saved token

Output is masked by default. To check availability in a script, discard stdout and use the exit status. With no saved token, RC8 exits with status 1.

```console
$ dotenvx token > /dev/null && echo 'Saved token available'
```
{: copy="dotenvx token > /dev/null && echo 'Saved token available'"}

## --unmask

Return the full token. Pass it directly to a trusted consumer that reads standard input. This example discards it so the value stays out of the terminal and logs.

```console
$ dotenvx token --unmask > /dev/null
```
{: copy="dotenvx token --unmask > /dev/null"}

## Global logging options

The global flags -v (--verbose), -d (--debug), and -l (--log-level) control diagnostics. The log levels are error, warn, info, verbose, and debug. Output masking is controlled separately by --unmask.

```console
$ dotenvx token --help
```
{: copy="dotenvx token --help"}
