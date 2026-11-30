---
doc_type: cli
title: armor pull
eyebrow: dotenvx armor
eyebrow_href: "/docs/cli/armor/introduction/"
description: Pull an armored private key into .env.keys.
permalink: "/docs/cli/armor/pull/"
redirect_from:
- "/docs/advanced/armor-pull"
- "/docs/advanced/armor-pull/"
- "/docs/ref/cli/armor/pull"
- "/docs/ref/cli/armor/pull/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Armor
  href: "/docs/cli/armor/introduction/"
command: dotenvx armor pull
options_title: Options
options:
- title: armor pull --file
  href: "/docs/cli/armor/pull-f/"
- title: armor pull --token
  href: "/docs/cli/armor/pull-token/"
- title: armor pull --team
  href: "/docs/cli/armor/pull-team/"
global_options: true
---

Copy a private key from Dotenvx Armor into `.env.keys`.

```console
$ dotenvx armor pull
```
{: copy="dotenvx armor pull"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The examples below use the command syntax from Dotenvx 2.38.2 help. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## --file (-f)

Copy the matching private key into .env.keys for a particular env file. This example selects the production env file.

```console
$ dotenvx armor pull -f .env.production
```
{: copy="dotenvx armor pull -f .env.production"}

## --team

Name the Armor team for this operation. Replace example-team with the team that owns the project.

```console
$ dotenvx armor pull --team example-team
```
{: copy="dotenvx armor pull --team example-team"}

## --token

Supply an access token for this request. The example uses a dummy token. Treat a real token as a credential and keep it out of shell history and logs.

```console
$ dotenvx armor pull --token example-token
```
{: copy="dotenvx armor pull --token example-token"}
