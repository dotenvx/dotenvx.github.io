---
title: API
description: API endpoints available through Dotenvx Armor.
permalink: /docs/api/
main_layout: wide
---



Served from `https://armor.dotenvx.com`. Every call takes an agent token, from Armor's Settings › Agent Tokens.

<table class="main-data-table" id="api-endpoints">
  <tbody>
    <tr class="main-endpoint-group"><th scope="rowgroup" colspan="2">Keys</th></tr>
    <tr><td><code>GET&nbsp; /api/armor/teams/:team/keypairs</code></td><td>List keys</td></tr>
    <tr><td><code>GET&nbsp; /api/armor/teams/:team/keypairs/:public_key</code></td><td>Read a key</td></tr>
    <tr><td><code>POST /api/armor/teams/:team/keypairs/:public_key/name</code></td><td>Rename a key</td></tr>
    <tr><td><code>POST /api/armor/teams/:team/keypairs/:public_key/settings/guard</code></td><td>Require approval</td></tr>
    <tr><td><code>POST /api/armor/teams/:team/keypairs/:public_key/members/:member_id/grant</code></td><td>Grant a member access</td></tr>
    <tr><td><code>POST /api/armor/teams/:team/keypairs/:public_key/members/:member_id/revoke</code></td><td>Revoke a member's access</td></tr>
    <tr><td><code>POST /api/armor/up</code></td><td>Armor a key (up)</td></tr>
    <tr><td><code>POST /api/armor/down</code></td><td>Remove a key (down)</td></tr>
    <tr><td><code>POST /api/armor/pull</code></td><td>Pull a private key</td></tr>
    <tr><td><code>POST /api/armor/keyring</code></td><td>Read the keyring</td></tr>
  </tbody>
  <tbody>
    <tr class="main-endpoint-group"><th scope="rowgroup" colspan="2">Team</th></tr>
    <tr><td><code>GET&nbsp; /api/armor/teams/:team</code></td><td>Read the team, plan and your role</td></tr>
    <tr><td><code>GET&nbsp; /api/armor/teams/:team/members</code></td><td>List members</td></tr>
    <tr><td><code>POST /api/armor/teams/:team/members/:member_id/keypairs/:public_key/grant</code></td><td>Grant a member a key</td></tr>
    <tr><td><code>POST /api/armor/teams/:team/members/:member_id/keypairs/:public_key/revoke</code></td><td>Revoke a member's key</td></tr>
    <tr><td><code>GET&nbsp; /api/armor/teams/:team/invitations</code></td><td>List invitations</td></tr>
    <tr><td><code>GET&nbsp; /api/armor/teams/:team/join_requests</code></td><td>List join requests</td></tr>
  </tbody>
  <tbody>
    <tr class="main-endpoint-group"><th scope="rowgroup" colspan="2">Logs</th></tr>
    <tr><td><code>GET&nbsp; /api/armor/teams/:team/logs</code></td><td>Read the audit log</td></tr>
    <tr><td><code>GET&nbsp; /api/armor/teams/:team/logs/:id</code></td><td>Read one event (raw JSON)</td></tr>
  </tbody>
</table>

```console
$ curl "https://armor.dotenvx.com/api/armor/teams/TEAM/keypairs" --oauth2-bearer "$DOTENVX_AGENT_TOKEN"
```
{: copy="false"}

See [Errors](/docs/errors) for Armor error codes and [Events](/docs/events) for activity names recorded by these operations.
