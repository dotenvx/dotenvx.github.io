---
doc_type: cli
title: info
description: Print information about the installed Dotenvx build.
permalink: "/docs/cli/info/"
command: dotenvx info
global_options: true
options:
- title: info --pretty-print
  href: "/docs/cli/info-pretty-print/"
---

Print information about the installed Dotenvx build.

```console
$ dotenvx info
```
{: copy="dotenvx info"}

## Read build metadata

The default output is one JSON object with name, os, arch, version, build, and directory. To report the version and build without sharing the installation path, select just those fields with jq.

```console
$ dotenvx info | jq '[.version, .build]'
```
{: copy="dotenvx info | jq '[.version, .build]'"}

## --pretty-print (-pp)

Indent the JSON to inspect it locally. The directory field contains the installation path.

```console
$ dotenvx info --pretty-print
```
{: copy="dotenvx info --pretty-print"}

## Global logging options

The global flags -v (--verbose), -d (--debug), and -l (--log-level) control diagnostics. The log levels are error, warn, info, verbose, and debug. This reads just the version with jq. In Core RC6, info --help is rejected; run dotenvx --help for the top-level command list.

```console
$ dotenvx info --log-level error | jq -r '.version'
```
{: copy="dotenvx info --log-level error | jq -r '.version'"}
