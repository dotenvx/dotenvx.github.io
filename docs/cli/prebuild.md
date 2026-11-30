---
doc_type: cli
title: Prebuild
description: Check env files before a Docker build.
permalink: "/docs/cli/prebuild/"
redirect_from:
- "/docs/advanced/prebuild"
- "/docs/advanced/prebuild/"
- "/docs/ref/cli/prebuild"
- "/docs/ref/cli/prebuild/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Options
options:
- title: prebuild directory
  href: "/docs/cli/prebuild-directory/"
video: cli-prebuild
command: dotenvx prebuild
global_options: true
---

Deprecated. Use [`dotenvx protect --docker`](/docs/cli/protect-docker/) instead. The build check is unchanged; `prebuild` remains available with a deprecation warning.

```docker
# Dockerfile
RUN curl -fsS https://dotenvx.sh | sh

...

RUN dotenvx protect --docker
CMD ["dotenvx", "run", "--", "node", "index.js"]
```
{: copy="# Dockerfile"}

Requires the prebuild build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

Core 3.0.0-rc2 requires the prebuild feature even to display command help. The worked examples below use Dotenvx 2.38.2.

## Check a Docker build context

In an empty directory, create a dummy plaintext env file and check the directory before building the image. The check flags the file.

```console
$ echo DEMO_NAME=sample > .env
$ dotenvx prebuild
```
{: copy="echo DEMO_NAME=sample > .env
dotenvx prebuild"}

## Choose a directory

Check the directory you intend to use as the Docker build context. This example uses the legacy spelling. The current replacement is dotenvx protect --docker.

```console
$ mkdir -p app
$ echo DEMO_NAME=sample > app/.env
$ dotenvx prebuild app
```
{: copy="mkdir -p app
echo DEMO_NAME=sample > app/.env
dotenvx prebuild app"}
