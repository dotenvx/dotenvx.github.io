---
doc_type: cli
title: Gitignore
description: Append patterns to ignore files.
permalink: "/docs/cli/gitignore/"
redirect_from:
- "/docs/advanced/gitignore"
- "/docs/advanced/gitignore/"
- "/docs/ref/cli/gitignore"
- "/docs/ref/cli/gitignore/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Options
options:
- title: gitignore --pattern
  href: "/docs/cli/gitignore-pattern/"
video: cli-gitignore
command: dotenvx gitignore
global_options: true
---

```console
$ dotenvx gitignore
▣ ignored .env* (.gitignore)
```
{: copy="dotenvx gitignore"}

Requires the gitignore build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

Core 3.0.0-rc2 requires the gitignore feature even to display command help. The worked examples below use Dotenvx 2.38.2.

## Ignore env files

Try the default pattern in a fresh Git repository. Ask Git which rule matches the dummy file.

```console
$ git init -q
$ touch .env.local
$ dotenvx gitignore
$ git check-ignore -v .env.local
```
{: copy="git init -q
touch .env.local
dotenvx gitignore
git check-ignore -v .env.local"}

## --pattern

In a separate empty repository, ignore only the key filename. Quote wildcard patterns when passing them through a shell.

```console
$ git init -q
$ touch .env.keys
$ dotenvx gitignore --pattern '.env.keys'
$ git check-ignore -v .env.keys
```
{: copy="git init -q
touch .env.keys
dotenvx gitignore --pattern '.env.keys'
git check-ignore -v .env.keys"}
