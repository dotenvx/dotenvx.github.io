---
doc_type: cli
title: Precommit
description: Check staged env files before committing.
permalink: "/docs/cli/precommit/"
redirect_from:
- "/docs/advanced/precommit"
- "/docs/advanced/precommit/"
- "/docs/ref/cli/precommit"
- "/docs/ref/cli/precommit/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Options
options:
- title: precommit --install
  href: "/docs/cli/precommit-install/"
- title: precommit --uninstall
  href: "/docs/cli/precommit-uninstall/"
- title: precommit directory
  href: "/docs/cli/precommit-directory/"
video: cli-precommit
command: dotenvx precommit
global_options: true
---

Check staged env files before committing.

```console
$ dotenvx precommit
```
{: copy="dotenvx precommit"}

Deprecated in Dotenvx 3.0. It still runs but prints a warning. Use [dotenvx protect](/docs/cli/protect/) instead.

## Check staged files

In an empty directory, stage a dummy plaintext env file. The check should exit unsuccessfully before a commit is made.

```console
$ git init -q
$ echo DEMO_NAME=sample > .env
$ git add -f .env
$ dotenvx precommit
```
{: copy="git init -q
echo DEMO_NAME=sample > .env
git add -f .env
dotenvx precommit"}

## Choose a directory

From the parent of a test repository named demo, pass its path to check that repository.

```console
$ dotenvx precommit demo
```
{: copy="dotenvx precommit demo"}

## --install (-i)

Inside a disposable repository, install the pre-commit hook and check that it is executable.

```console
$ dotenvx precommit --install
$ test -x .git/hooks/pre-commit
```
{: copy="dotenvx precommit --install
test -x .git/hooks/pre-commit"}

## --uninstall

Remove the Dotenvx hook installed in the preceding example.

```console
$ dotenvx precommit --uninstall
```
{: copy="dotenvx precommit --uninstall"}
