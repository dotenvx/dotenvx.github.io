---
doc_type: cli
title: push
eyebrow: dotenvx armor
eyebrow_href: "/docs/cli/armor/introduction/"
description: Push an armored private key.
permalink: "/docs/cli/armor/push/"
redirect_from:
- "/docs/advanced/armor-push"
- "/docs/advanced/armor-push/"
- "/docs/ref/cli/armor/push"
- "/docs/ref/cli/armor/push/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Armor
  href: "/docs/cli/armor/introduction/"
command: dotenvx armor push
global_options: true
options:
- title: armor push --file
  href: "/docs/cli/armor-push-f/"
- title: armor push --token
  href: "/docs/cli/armor-push-token/"
- title: armor push --team
  href: "/docs/cli/armor-push-team/"
---

```console
$ dotenvx armor push
```
{: copy="dotenvx armor push"}

Use a specific env file.

```console
$ dotenvx armor push -f .env.production
```
{: copy="dotenvx armor push -f .env.production"}

Use a token or team.

```console
$ dotenvx armor push --token token --team team
```
{: copy="dotenvx armor push --token token --team team"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The examples below use the command syntax from Dotenvx 2.38.2 help. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## --file (-f)

Push the matching key to Armor for a particular env file. This example selects the production env file.

```console
$ dotenvx armor push -f .env.production
```
{: copy="dotenvx armor push -f .env.production"}

## --team

Name the Armor team for this operation. Replace example-team with the team that owns the project.

```console
$ dotenvx armor push --team example-team
```
{: copy="dotenvx armor push --team example-team"}

## --token

Supply an access token for this request. The example uses a dummy token. Treat a real token as a credential and keep it out of shell history and logs.

```console
$ dotenvx armor push --token example-token
```
{: copy="dotenvx armor push --token example-token"}
