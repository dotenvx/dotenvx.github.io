---
doc_type: cli
title: Ls
description: List matching env files.
permalink: "/docs/cli/ls/"
redirect_from:
- "/docs/cli/ext"
- "/docs/cli/ext-ls"
- "/docs/cli/ext-ls-directory"
- "/docs/cli/ext-ls-directory/"
- "/docs/cli/ext-ls-ef"
- "/docs/cli/ext-ls-ef/"
- "/docs/cli/ext-ls-f"
- "/docs/cli/ext-ls-f/"
- "/docs/cli/ext-ls/"
- "/docs/cli/ext/"
- "/docs/ref/cli/ls"
- "/docs/ref/cli/ls/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
video: cli-ls
command: dotenvx ls
global_options: true
options:
- title: ls --file
  href: "/docs/cli/ls-f/"
- title: ls --exclude-file
  href: "/docs/cli/ls-ef/"
- title: ls --json
  href: "/docs/cli/ls-json/"
---

```console
$ dx ls
├─ .env.production
├─ .env
└─ apps
   └─ backend
      └─ .env
```
{: copy="dx ls"}

Pass a directory to list `.env` files under that path.

```console
$ dx ls apps/backend
└─ .env
```
{: copy="dx ls apps/backend"}

## JSON output

Use `--json` to print matching `.env` files as a JSON array of absolute filepaths.

```console
$ dx ls --json
[
  "/path/to/project/.env",
  "/path/to/project/apps/backend/.env"
]
```
{: copy="dx ls --json"}

Progress and summary details are written to stderr, so stdout can be safely piped to another command or file.

```console
$ dx ls --json > dotenv-files.json
```
{: copy="dx ls --json > dotenv-files.json"}

## Search a directory

Start in an empty directory. Pass the project directory to search its subdirectories. The listing shows paths.

```console
$ mkdir -p demo/backend
$ touch demo/.env.local demo/backend/.env.production
$ dx ls demo
```
{: copy="mkdir -p demo/backend
touch demo/.env.local demo/backend/.env.production
dx ls demo"}

## --file (-f)

Quote a pattern to let Dotenvx match it. This selects production files in the demo tree.

```console
$ dx ls demo -f '.env.production'
```
{: copy="dx ls demo -f '.env.production'"}

## Exclude a filename (-ef)

Exclude local overrides from the listing.

```console
$ dx ls demo -ef '.env.local'
```
{: copy="dx ls demo -ef '.env.local'"}

## Read paths in a script

Pipe the JSON array straight to jq. Each result is an absolute path.

```console
$ dx ls demo --json | jq -r '.[]'
```
{: copy="dx ls demo --json | jq -r '.[]'"}
