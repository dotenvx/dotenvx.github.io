---
doc_type: cli
title: Genexample
description: Generate an .env.example file.
permalink: "/docs/cli/genexample/"
redirect_from:
- "/docs/advanced/genexample"
- "/docs/advanced/genexample/"
- "/docs/ref/cli/genexample"
- "/docs/ref/cli/genexample/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Options
options:
- title: genexample --file
  href: "/docs/cli/genexample-f/"
- title: genexample directory
  href: "/docs/cli/genexample-directory/"
command: dotenvx genexample
global_options: true
---

```console
$ echo "HELLO=World" > .env

$ dotenvx genexample
▣ generated (.env.example)
```
{: copy="echo \"HELLO=World\" > .env
dotenvx genexample"}

```dotenv
# .env.example
HELLO=""
```
{: copy="false"}

Requires the genexample build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

Core 3.0.0-rc2 requires the genexample feature even to display command help. The worked examples below use Dotenvx 2.38.2.

## Generate a template

Run in an empty directory. Inspect the generated file to see the variable name with an empty value.

```console
$ echo DEMO_NAME=sample > .env
$ dotenvx genexample
$ cat .env.example
```
{: copy="echo DEMO_NAME=sample > .env
dotenvx genexample
cat .env.example"}

## Choose a directory

Generate the template inside a subproject by passing its directory.

```console
$ mkdir -p app
$ echo DEMO_PORT=3000 > app/.env
$ dotenvx genexample app
$ cat app/.env.example
```
{: copy="mkdir -p app
echo DEMO_PORT=3000 > app/.env
dotenvx genexample app
cat app/.env.example"}

## --file (-f)

Choose the input files explicitly to include names from both environments. Run this in the same directory as the first example.

```console
$ echo DEMO_REGION=example > .env.production
$ dotenvx genexample -f .env .env.production
$ cat .env.example
```
{: copy="echo DEMO_REGION=example > .env.production
dotenvx genexample -f .env .env.production
cat .env.example"}

In 2.38.2, generating into an existing .env.example preserves existing assignments and their values, and appends missing names with empty values. Review existing template values before committing the file.
