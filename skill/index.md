---
title: "Dotenvx Skill · No More Plaintext .env–Encrypted by Your Agent"
social_title: "Dotenvx Skill · No More Plaintext .env–Encrypted by Your Agent"
main_title: "Dotenvx Skill"
description: "Your coding agent encrypts every .env file it touches. One skill for Claude Code, Codex, Cursor and more."
permalink: /skill/
main_layout: single
code_highlighting: true
---

> No More Plaintext .env–Encrypted by Your Agent

Your agent writes your `.env` files now. This skill makes it encrypt every one.

---

## Install

```console
$ npx skills add https://dotenvx.com
```
{: copy="npx skills add https://dotenvx.com"}

Works with Claude Code, Codex, Cursor and more.

Or tell your agent:

```text
Install the skill at https://dotenvx.com/.well-known/agent-skills/dotenvx/SKILL.md
```
{: copy="Install the skill at https://dotenvx.com/.well-known/agent-skills/dotenvx/SKILL.md"}

---

## What It Does

- **Always encrypts.** Any secret your agent adds goes into an encrypted `.env` file.
- **Never shows a secret.** No `cat .env`, no printing values, nothing in logs or chat.
- **Keeps your app running.** It starts it with `dx run`, so your code stays the same.
- **Keeps the key out of git.** `.env.keys` goes in `.gitignore` first.

---

## The Skill

It's one file. Read it before you install it.

{% capture skill %}{% include skill.txt %}{% endcapture %}
~~~~text
{{ skill | strip }}
~~~~
