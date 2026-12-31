---
title: MCP
main_layout: single
code_highlighting: true
description: "Connect Dotenvx to your coding agent."
permalink: /docs/mcp/
# The hero is a GIF, so links share one frame of it.
image:
  path: "/assets/img/screenshots/mcp/connect.png"
  width: 1000
  height: 1424
og_image: false
eyebrow: Docs
eyebrow_href: "/docs/introduction/"
---

```text
https://app.dotenvx.com/mcp
```
{: copy="https://app.dotenvx.com/mcp"}

<p><img class="main-image" src="{{ '/assets/img/screenshots/mcp/connect.gif' | relative_url }}" alt="Adding Dotenvx to a chat app: Plugins, Add, Add custom MCP server, the address https://app.dotenvx.com/mcp, and Connect. Then the chat is asked to show my Dotenvx armor, and answers with a castle and a table of 9 keys, 40 days guarded and 5 members." width="1000" height="1424"></p>

---

## Claude Desktop

Open **Plugins**, click **Add**, then **Add custom connector**. Enter the server URL.

```text
https://app.dotenvx.com/mcp
```
{: copy="https://app.dotenvx.com/mcp"}

Click **Continue** and name it.

```text
Dotenvx
```
{: copy="Dotenvx"}

Click **Add**. Your browser opens. Sign in and press **Connect**.

Now ask for your armor.

```text
show my dotenvx armor
```
{: copy="show my dotenvx armor"}

<p><img class="main-image" src="{{ '/assets/img/screenshots/mcp/claude-desktop.gif' | relative_url }}" alt="Adding Dotenvx to Claude Desktop: Plugins, Add, Add custom connector, the server URL, Continue, the name, Add, and Connect. Then the chat is asked to show my Dotenvx armor, and answers with a castle and a table of 9 keys, 40 days guarded and 5 members." width="1000" height="1424" loading="lazy"></p>

On a Team or Enterprise plan, an owner adds it first under Organization settings → Connectors. Then each person connects.

## Claude Code

In your terminal, add Dotenvx.

```console
$ claude mcp add --scope user --transport http dotenvx https://app.dotenvx.com/mcp
```
{: copy="claude mcp add --scope user --transport http dotenvx https://app.dotenvx.com/mcp"}

Then open Claude Code.

```console
$ claude
```
{: copy="claude"}

Then type `/mcp`.

```text
/mcp
```
{: copy="/mcp"}

Pick `dotenvx`, then **Authenticate**. Your browser opens. Sign in and press **Connect**.

```text
Signed in and connected to dotenvx.
```

Now ask for your armor.

```text
show my dotenvx armor
```
{: copy="show my dotenvx armor"}

<p><img class="main-image" src="{{ '/assets/img/screenshots/mcp/claude-code.gif' | relative_url }}" alt="Adding Dotenvx to Claude Code: claude mcp add in the terminal, claude, /mcp, Authenticate, and Connect in the browser. Then it is signed in, and show my dotenvx armor answers with a table of 9 keys, 40 days guarded and 5 members." width="1000" height="1424" loading="lazy"></p>

---

## ChatGPT Desktop

Open **Plugins**, click **Add**, then **Add custom MCP server**. Name it.

```text
Dotenvx
```
{: copy="Dotenvx"}

Enter the server URL.

```text
https://app.dotenvx.com/mcp
```
{: copy="https://app.dotenvx.com/mcp"}

Leave **Authentication** on OAuth. Check **I understand and want to continue** and click **Create as a plugin**. Your browser opens. Sign in and press **Connect**.

Now ask for your armor.

```text
show my dotenvx armor
```
{: copy="show my dotenvx armor"}

<p><img class="main-image" src="{{ '/assets/img/screenshots/mcp/chatgpt-desktop.gif' | relative_url }}" alt="Adding Dotenvx to ChatGPT Desktop: Plugins, Add, Add custom MCP server, the name and server URL, Create as a plugin, and Connect. Then the chat is asked to show my Dotenvx armor, and answers with a castle and a table of 9 keys, 40 days guarded and 5 members." width="1000" height="1424" loading="lazy"></p>

## Codex

In your terminal, add Dotenvx.

```console
$ codex mcp add dotenvx --url https://app.dotenvx.com/mcp
```
{: copy="codex mcp add dotenvx --url https://app.dotenvx.com/mcp"}

Your browser opens. Sign in and press **Connect**.

```text
Successfully logged in.
```

Then open Codex.

```console
$ codex
```
{: copy="codex"}

Now ask for your armor.

```text
show my dotenvx armor
```
{: copy="show my dotenvx armor"}

<p><img class="main-image" src="{{ '/assets/img/screenshots/mcp/codex.gif' | relative_url }}" alt="Adding Dotenvx to Codex: codex mcp add in the terminal, and Connect in the browser. Then codex is opened, and show my dotenvx armor answers with a table of 9 keys, 40 days guarded and 5 members." width="1000" height="1424" loading="lazy"></p>

---

## Ask

Start a new chat and ask for one of these.

- Show my Dotenvx armor
- Show my Dotenvx backup
- Show my Dotenvx pulse
- Who used our production key this week?
- How do I encrypt my .env with Dotenvx?

<p><a href="{{ '/assets/img/screenshots/armor/claude.png' | relative_url }}?v6"><img class="main-image" src="{{ '/assets/img/screenshots/armor/claude.png' | relative_url }}?v6" alt="Claude asked to show my Dotenvx armor: the team drawn as a castle, a tower for each of 5 people, with 9 keys guarded for 40 days." width="2000" height="2848" loading="lazy"></a></p>

## Tools

Every tool only reads.

| Tool | What it reads |
| --- | --- |
| `armor` | A team's castle: its people, keys and days guarded |
| `armor_teams` | Your teams and your role on each |
| `armor_logs` | A team's audit log, for owners and admins |
| `armor_log` | One event from that log |
| `armor_keyring` | The private key for one encrypted `.env` file |
| `backup` | What is backed up and when, never the keys or files |
| `pulse` | Your last 30 days and your stamps |
| `docs` | These docs |
