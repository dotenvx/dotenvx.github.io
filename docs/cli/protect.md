---
doc_type: cli
title: protect
description: Protect secrets from code commits.
permalink: "/docs/cli/protect/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
related:
- title: Encrypt
  href: "/docs/cli/encrypt/"
- title: Private-key files
  href: "/docs/env-keys-file/"
- title: Precommit
  href: "/docs/cli/precommit/"
command: dotenvx protect
options_title: Options
options:
- title: protect --docker
  href: "/docs/cli/protect-docker-directory/"
- title: protect --docker
  href: "/docs/cli/protect-docker/"
global_options: true
---

Run once to protect existing and future repositories on this machine:

```console
$ dotenvx protect
⛉ protection: full (.env*, .env.keys*)
```
{: copy="dotenvx protect"}

That's it! Attempts to add unencrypted .env secrets to a commit by you (or your coding agent) will be blocked. It even works if your coding agent attempts git add -f.

{% include components/design-video.html mp4="https://github.com/user-attachments/assets/da8da6ec-7acb-4d37-8283-7bf3e7856ac3" hide_title=true %}

Watch dotenvx protect in action above.

Under the hood, this uses a Git filter to check env files before they're staged, letting encrypted files through unchanged. It's installed globally for your Git user, so it works across existing and future repositories on this machine.

{% capture protect_faq_items %}
  <li>
    <span class="design-list-label">Does it protect <strong>existing and future repositories</strong>?</span>
    <span class="design-list-meta">Yes</span>
  </li>
  <li>
    <span class="design-list-label">Does it work in <strong>monorepos and subdirectories</strong>?</span>
    <span class="design-list-meta">Yes</span>
  </li>
  <li>
    <span class="design-list-label">Does the plaintext check block <strong>git add -f</strong> too?</span>
    <span class="design-list-meta">Yes</span>
  </li>
  <li>
    <span class="design-list-label">Can I still commit <strong>encrypted env files</strong>?</span>
    <span class="design-list-meta">Yes</span>
  </li>
  <li>
    <span class="design-list-label">Can I check <strong>Docker builds</strong> with dotenvx protect --docker?</span>
    <span class="design-list-meta">Yes</span>
  </li>
{% endcapture %}
{% include components/design-list.html title="FAQ" items=protect_faq_items %}

Requires the protect build feature. Add it with [dotenvx install --add](/docs/cli/install-add/).

Core 3.0.0-rc2 requires the protect feature even to display command help. The examples below were tested with Dotenvx 2.38.2. Its interactive setup offers separate protections for plaintext env files and private-key files. In a noninteractive shell it enables the plaintext filter only.

## Check Git staging

After enabling Git protection, try staging a dummy plaintext value in an empty test repository. Git reports a clean-filter error and leaves the file unstaged.

```console
$ git init -q
$ echo DEMO=sample > .env
$ git add -f .env
```
{: copy="git init -q
echo DEMO=sample > .env
git add -f .env"}

## --docker

From an empty test directory, create a dummy plaintext env file. The check exits with status 1. It runs directly on the files without starting a Docker build.

```console
$ echo DEMO=sample > .env
$ dotenvx protect --docker
```
{: copy="echo DEMO=sample > .env
dotenvx protect --docker"}

## Exclude a file from the build context

In the same test directory, add the filename to .dockerignore and repeat the check. It now exits successfully.

```console
$ echo .env >> .dockerignore
$ dotenvx protect --docker
```
{: copy="echo .env >> .dockerignore
dotenvx protect --docker"}

## Check a specific directory

Pass the directory after --docker. From an empty parent directory, this checks the dummy plaintext env file under app and reports a failure.

```console
$ mkdir -p app
$ echo DEMO=sample > app/.env
$ dotenvx protect --docker app
```
{: copy="mkdir -p app
echo DEMO=sample > app/.env
dotenvx protect --docker app"}
