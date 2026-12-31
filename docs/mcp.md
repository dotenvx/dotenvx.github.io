---
title: MCP
main_layout: single
code_highlighting: true
description: "Connect Dotenvx to Claude, ChatGPT or Codex, and ask for your Armor, Backup and Pulse in the chat."
permalink: /docs/mcp/
eyebrow: Docs
eyebrow_href: "/docs/introduction/"
---

Add Dotenvx to Claude, ChatGPT or Codex with one address.

```text
https://app.dotenvx.com/mcp
```
{: copy="https://app.dotenvx.com/mcp"}

There is no key to paste. You sign in to Dotenvx in your browser and press Connect. Don't have an account? [Sign up](https://app.dotenvx.com/signup), it's free.

## Claude

1. Open [Customize → Connectors](https://claude.ai/customize/connectors) and click **Add custom connector**.
2. Name it `Dotenvx` and enter `https://app.dotenvx.com/mcp`.
3. Click **Add**, then **Connect**, and sign in.

On a Team or Enterprise plan, an owner adds it first under Organization settings → Connectors. Then each person connects.

### Claude Code

Add it in Claude, as above. Claude Code has it too when you're logged in with the same Claude account. Type `/mcp` to check.

## ChatGPT

1. On the web, open [Plugins](https://chatgpt.com/plugins), click **+**, then **Add custom MCP server**.
2. Fill in the form.

   | Field | Value |
   | --- | --- |
   | Name | `Dotenvx` |
   | Server URL | `https://app.dotenvx.com/mcp` |
   | Authentication | `OAuth` |

3. Check **I understand and want to continue** and click **Create as a plugin**.
4. Install the plugin, sign in, and press **Connect**.

## Codex

```console
$ codex mcp add dotenvx --url https://app.dotenvx.com/mcp
$ codex mcp login dotenvx
```
{: copy="codex mcp add dotenvx --url https://app.dotenvx.com/mcp
codex mcp login dotenvx"}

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

## Private keys

`armor_keyring` gives your agent a real private key, so it can run your app where it can't reach Armor itself, like in a sandbox. It follows the same rules as `dx run`: only keys you have access to, and a key that needs approval waits for it.

## Disconnect

Remove Dotenvx in the app you added it to. Then revoke its token under [User Tokens](https://app.dotenvx.com/account/tokens).
