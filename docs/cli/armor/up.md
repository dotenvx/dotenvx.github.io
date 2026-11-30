---
doc_type: cli
title: armor up
eyebrow: dotenvx armor
eyebrow_href: "/docs/cli/armor/introduction/"
description: Armor a private key.
permalink: "/docs/cli/armor/up/"
redirect_from:
- "/docs/advanced/armor-up"
- "/docs/advanced/armor-up/"
- "/docs/ref/cli/armor/up"
- "/docs/ref/cli/armor/up/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Armor
  href: "/docs/cli/armor/introduction/"
video: cli-armor-up
command: dotenvx armor up
options_title: Options
options:
- title: armor up --file
  href: "/docs/cli/armor/up-f/"
- title: armor up --token
  href: "/docs/cli/armor/up-token/"
- title: armor up --team
  href: "/docs/cli/armor/up-team/"
global_options: true
---

Move a private key from `.env.keys` into Dotenvx Armor.

```console
$ dotenvx armor up
```
{: copy="dotenvx armor up"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The examples below use the command syntax from Dotenvx 2.38.2 help. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## --file (-f)

Move the matching local private key into Armor for a particular env file. This example selects the production env file.

```console
$ dotenvx armor up -f .env.production
```
{: copy="dotenvx armor up -f .env.production"}

## --team

Name the Armor team for this operation. Replace example-team with the team that owns the project.

```console
$ dotenvx armor up --team example-team
```
{: copy="dotenvx armor up --team example-team"}

## --token

Supply an access token for this request. The example uses a dummy token. Treat a real token as a credential and keep it out of shell history and logs.

```console
$ dotenvx armor up --token example-token
```
{: copy="dotenvx armor up --token example-token"}
