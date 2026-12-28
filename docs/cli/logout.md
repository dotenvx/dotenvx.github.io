---
doc_type: cli
title: logout
description: Log out of Dotenvx.
permalink: "/docs/cli/logout/"
command: dotenvx logout
global_options: true
options:
- title: logout --hostname
  href: "/docs/cli/logout-hostname/"
---

Log out of Dotenvx.

```console
$ dx logout
```
{: copy="dx logout"}

## --hostname

Sign out of the service you used for login. Replace the example URL with that service URL.

```console
$ dx logout --hostname https://armor.example.com
```
{: copy="dx logout --hostname https://armor.example.com"}

## Check for a saved token

After signing out, run token with stdout redirected. With no saved token, RC8 exits with status 1 and suggests running dx login.

```console
$ dx token > /dev/null
```
{: copy="dx token > /dev/null"}

## Global logging options

The global flags -v (--verbose), -d (--debug), and -l (--log-level) control diagnostics. The log levels are error, warn, info, verbose, and debug. This displays the options for logout.

```console
$ dx logout --help
```
{: copy="dx logout --help"}
