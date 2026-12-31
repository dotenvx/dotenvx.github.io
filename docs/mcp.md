---
title: MCP
main_layout: single
code_highlighting: true
description: "Connect Dotenvx to your coding agent."
permalink: /docs/mcp/
# What a shared link shows.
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

---

## Claude Desktop

<p><img class="main-image" src="{{ '/assets/img/screenshots/mcp/claude-desktop.gif' | relative_url }}" alt="Adding Dotenvx to Claude Desktop: Plugins, Add, Add custom connector, the server URL, Continue, the name, Add, and Connect. Then the chat is asked to show my Dotenvx armor, and answers with a castle and a table of 9 keys, 40 days guarded and 5 members." width="1000" height="1424" loading="lazy"></p>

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

On a Team or Enterprise plan, an owner adds it first under Organization settings → Connectors. Then each person connects.

## Claude Code

<p><img class="main-image" src="{{ '/assets/img/screenshots/mcp/claude-code.gif' | relative_url }}" alt="Adding Dotenvx to Claude Code: claude mcp add in the terminal, claude, /mcp, Authenticate, and Connect in the browser. Then it is signed in, and show my dotenvx armor answers with a table of 9 keys, 40 days guarded and 5 members." width="1000" height="1424" loading="lazy"></p>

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

### HTTP ERROR 431

<p><img class="main-image" src="{{ '/assets/img/screenshots/mcp/localhost-cookies.gif' | relative_url }}" alt="Clearing localhost cookies in Chrome: the info icon left of the address, Cookies and site data, Manage on-device site data, delete localhost, Done. Then Authenticate again in Claude Code, and it is signed in." width="1000" height="1424" loading="lazy"></p>

Your browser has too many `localhost` cookies, from your local projects. Clear them in Chrome.

1. Click the info icon left of the address, then **Cookies and site data**.
2. Click **Manage on-device site data**, delete `localhost`, and click **Done**.
3. In Claude Code, choose **Authenticate** again.

This logs you out of your local projects.

---

## ChatGPT Desktop

<p><img class="main-image" src="{{ '/assets/img/screenshots/mcp/chatgpt-desktop.gif' | relative_url }}" alt="Adding Dotenvx to ChatGPT Desktop: Plugins, Add, Add custom MCP server, the name and server URL, Create as a plugin, and Connect. Then the chat is asked to show my Dotenvx armor, and answers with a castle and a table of 9 keys, 40 days guarded and 5 members." width="1000" height="1424" loading="lazy"></p>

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

## Codex

<p><img class="main-image" src="{{ '/assets/img/screenshots/mcp/codex.gif' | relative_url }}" alt="Adding Dotenvx to Codex: codex mcp add in the terminal, and Connect in the browser. Then codex is opened, and show my dotenvx armor answers with a table of 9 keys, 40 days guarded and 5 members." width="1000" height="1424" loading="lazy"></p>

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

---

## Tools

<p><a href="{{ '/assets/img/screenshots/armor/claude-code.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/armor/claude-code.png' | relative_url }}" alt="Claude Code asked to show my dotenvx armor: a chart in the terminal of keys guarded by Armor, growing from 2 to 9 in 40 days, and a table of how many keys each of 5 people can use." width="2000" height="2848" loading="lazy"></a></p>

Ask your agent what tools are available, and what you can ask for.

| Tool | What it reads |
| --- | --- |
| `armor` | A team's castle: its people, keys and days guarded |
| `armor_teams` | Your teams and your role on each |
| `armor_members` | Who is on a team and their role, for owners and admins |
| `armor_invitations` | A team's invitations, for owners and admins |
| `armor_logs` | A team's audit log, for owners and admins |
| `armor_log` | One event from that log |
| `armor_keyring` | The private key for one encrypted `.env` file |
| `backup` | What is backed up and when, never the keys or files |
| `pulse` | Your last 30 days and your stamps |
| `docs` | These docs |
