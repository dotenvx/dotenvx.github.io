---
doc_type: cli
title: login
description: Log in to Dotenvx.
permalink: "/docs/cli/login/"
command: dotenvx login
global_options: true
options:
- title: login --hostname
  href: "/docs/cli/login-hostname/"
---

Log in to Dotenvx.

```console
$ dotenvx login
```
{: copy="dotenvx login"}

## --hostname

Choose the service to sign in to. Replace the example URL with your service URL.

```console
$ dotenvx login --hostname https://armor.example.com
```
{: copy="dotenvx login --hostname https://armor.example.com"}

## Check the saved session

After signing in, check whether a token is available. Redirect the masked output so the shell prints only a confirmation on success.

```console
$ dotenvx token > /dev/null && echo 'Saved token available'
```
{: copy="dotenvx token > /dev/null && echo 'Saved token available'"}

## Global logging options

The global flags -v (--verbose), -d (--debug), and -l (--log-level) control diagnostics. The log levels are error, warn, info, verbose, and debug. This displays the options for login.

```console
$ dotenvx login --help
```
{: copy="dotenvx login --help"}
