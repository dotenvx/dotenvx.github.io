---
doc_type: cli
title: armor invite
description: Invite a member to your Armor team.
permalink: "/docs/cli/armor/invite/"
command: dotenvx armor invite
eyebrow: dotenvx armor
eyebrow_href: "/docs/cli/armor/introduction/"
global_options: true
options:
- title: armor invite --team
  href: "/docs/cli/armor/invite-team/"
- title: armor invite --email
  href: "/docs/cli/armor/invite-email/"
- title: armor invite --token
  href: "/docs/cli/armor/invite-token/"
---

Invite a member to your Armor team.

```console
$ dotenvx armor invite --email teammate@example.com
```
{: copy="dotenvx armor invite --email teammate@example.com"}

Requires the armor build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

The examples below use the command syntax from Dotenvx 2.38.2 help. Core 3.0.0-rc2 requires the Armor feature to display subcommand help.

## --email

Supply the address of the teammate to invite. The example uses a reserved example domain.

```console
$ dotenvx armor invite --email teammate@example.com
```
{: copy="dotenvx armor invite --email teammate@example.com"}

## --team

Choose which team to invite the teammate to.

```console
$ dotenvx armor invite --email teammate@example.com --team example-team
```
{: copy="dotenvx armor invite --email teammate@example.com --team example-team"}

## --token

Supply a token for the invitation request. Replace the dummy token only in a trusted local session.

```console
$ dotenvx armor invite --email teammate@example.com --token example-token
```
{: copy="dotenvx armor invite --email teammate@example.com --token example-token"}
