---
title: API
description: API endpoints for Dotenvx Armor, Backup, and Custom.
permalink: /docs/api/
main_layout: wide
---



## Dotenvx

Dotenvx does not have an API of its own. Its core encrypt, decrypt, get, set, and run workflows stay local—simple, private, and independent of a hosted service.

When you want more, each product adds its own endpoints: Armor for teams, Backup for your own private keys, and Custom for builds. They are served from `https://armor.dotenvx.com` and share one account. Authenticate with `Authorization: Bearer TOKEN`.

Requests and responses use JSON unless an endpoint returns a plain value. List endpoints accept `page` and `per`; `per` must be between 1 and 100.

## Account

One account covers every product. These take your login token: log in with `dotenvx login`, then use `dotenvx token --unmask` to retrieve it.

{% capture account_api %}
        <thead>
          <tr><th scope="col">Method</th><th scope="col">Endpoint</th><th scope="col">Description</th></tr>
        </thead>
        <tbody>
          <tr><td><code>GET</code></td><td><code>/api/account</code></td><td>Return the authenticated account, its Armor teams, and whether Backup is active.</td></tr>
          <tr><td><code>GET</code> / <code>POST</code> / <code>DELETE</code></td><td><code>/api/logout</code></td><td>Revoke the current login token.</td></tr>
        </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill design-api-table" content=account_api %}

## Armor

Off-device private keys, team access, Guard approvals, Enclave decryption, audit logs, and an API your agents can control. Team endpoints live under `/api/armor/teams/:team`, where `:team` is the team's slug.

### Tokens

Armor takes two kinds of token.

- **Agent token.** For automation: AI agents like Claude Code or Codex, and CI. A team admin creates one in Armor under Settings › Agent Tokens and checks the actions it is permitted to call. A new agent token can armor, remove, and pull keys and read the keyring; everything else is off until granted.
- **Login token.** Yours, from `dotenvx login`. It acts as you, with your role on the team.

Keys, Team, Logs, and the command protocol take either token unless a row says login token only. Your teams takes a login token.

### Keys

{% capture keypair_api %}
        <thead>
          <tr><th scope="col">Method</th><th scope="col">Endpoint</th><th scope="col">Description</th></tr>
        </thead>
        <tbody>
          <tr><td><code>GET</code></td><td><code>/api/armor/teams/:team/keypairs</code></td><td>List the team's keys. Paginate with <code>page</code> and <code>per</code>. Set <code>sort</code> to <code>name_asc</code>, <code>name_desc</code>, <code>public_key_asc</code>, or <code>public_key_desc</code>.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/armor/teams/:team/keypairs/:public_key</code></td><td>Read one key.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/teams/:team/keypairs/:public_key/name</code></td><td>Set or clear a key's name.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/teams/:team/keypairs/:public_key/members/:member_id/grant</code></td><td>Grant a team member access to a key.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/teams/:team/keypairs/:public_key/members/:member_id/revoke</code></td><td>Revoke a team member's access to a key.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/teams/:team/keypairs/:public_key/settings/guard</code></td><td>Turn Guard on or off for a key.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/teams/:team/keypairs/:public_key/settings/enclave</code></td><td>Turn Enclave on or off for a key. Login token only.</td></tr>
        </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill design-api-table" content=keypair_api %}

### Team

{% capture team_api %}
        <thead>
          <tr><th scope="col">Method</th><th scope="col">Endpoint</th><th scope="col">Description</th></tr>
        </thead>
        <tbody>
          <tr><td><code>GET</code></td><td><code>/api/armor/teams/:team</code></td><td>Read the team, its plan, and your role.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/armor/teams/:team/members</code></td><td>List the team's members.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/teams/:team/members/:member_id/keypairs/:public_key/grant</code></td><td>Grant a member access to a key.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/teams/:team/members/:member_id/keypairs/:public_key/revoke</code></td><td>Revoke a member's access to a key.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/armor/teams/:team/invitations</code></td><td>List the team's invitations.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/armor/teams/:team/join_requests</code></td><td>List the team's pending join requests.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/teams/:team/settings/join_requests</code></td><td>Turn join requests on or off for the team. Login token only.</td></tr>
        </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill design-api-table" content=team_api %}

Inviting a member and reviewing a join request are a person's to do, in Armor or with `dotenvx armor invite`.

### Logs

{% capture logs_api %}
        <thead>
          <tr><th scope="col">Method</th><th scope="col">Endpoint</th><th scope="col">Description</th></tr>
        </thead>
        <tbody>
          <tr><td><code>GET</code></td><td><code>/api/armor/teams/:team/logs</code></td><td>List the team's audit log, newest first. Account events such as <code>user/create</code>, <code>device/create</code>, and <code>oauth_token/*</code> are omitted. Filter with <code>action</code>, <code>actor</code>, <code>resource</code>, and <code>result</code>. <code>action</code> takes event names, comma-separated. <code>actor</code> takes usernames, or <code>missing</code> for events with no user. <code>resource</code> takes <code>keypair/PUBLIC_KEY</code>. <code>result</code> is <code>success</code> or <code>unsuccessful</code>.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/armor/teams/:team/logs/:id</code></td><td>Read one event as raw JSON.</td></tr>
        </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill design-api-table" content=logs_api %}

### Your teams

{% capture join_request_api %}
        <thead>
          <tr><th scope="col">Method</th><th scope="col">Endpoint</th><th scope="col">Description</th></tr>
        </thead>
        <tbody>
          <tr><td><code>GET</code></td><td><code>/api/armor/teams</code></td><td>List your teams.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/armor/keypairs</code></td><td>List keys across all your teams.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/armor/join_requests</code></td><td>List your join requests.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/join_requests</code></td><td>Request to join a team.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/join_requests/:id/cancel</code></td><td>Cancel one of your pending join requests.</td></tr>
        </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill design-api-table" content=join_request_api %}

### Dotenvx command protocol

Dotenvx uses these Armor endpoints to implement Armor-backed commands. Prefer the corresponding Dotenvx command unless you are building an Armor client. Up, down, push, pull, and move also need a `dotenvx-device-public-key` header; `dotenvx armor settings device --unmask` prints yours.

{% capture protocol_api %}
        <thead>
          <tr><th scope="col">Method</th><th scope="col">Endpoint</th><th scope="col">Description</th></tr>
        </thead>
        <tbody>
          <tr><td><code>POST</code></td><td><code>/api/armor/up</code></td><td>Move a private key into Armor.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/down</code></td><td>Remove a private key from Armor.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/pull</code></td><td>Pull a private key from Armor.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/keyring</code></td><td>Retrieve an armored private key, subject to its access settings.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/push</code></td><td>Push a private key to Armor.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/move</code></td><td>Move a key to another team.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/armor/decrypt</code></td><td>Decrypt encrypted values inside Enclave.</td></tr>
        </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill design-api-table" content=protocol_api %}

### Example

Set DOTENVX_AGENT_TOKEN to an agent token permitted to make these requests.

```console
$ curl "https://armor.dotenvx.com/api/armor/teams/TEAM/keypairs" --oauth2-bearer "$DOTENVX_AGENT_TOKEN"

$ curl "https://armor.dotenvx.com/api/armor/teams/TEAM/keypairs?sort=name_asc" --oauth2-bearer "$DOTENVX_AGENT_TOKEN"

$ curl "https://armor.dotenvx.com/api/armor/teams/TEAM/keypairs/PUBLIC_KEY/name" --json '{"name":"Production"}' --oauth2-bearer "$DOTENVX_AGENT_TOKEN"

$ curl "https://armor.dotenvx.com/api/armor/teams/TEAM/logs?action=keypair/access&per=20" --oauth2-bearer "$DOTENVX_AGENT_TOKEN"
```
{: copy="false"}

## Backup

An end-to-end encrypted copy of your private keys. Only you can decrypt it. `dotenvx backup` uses these endpoints with your login token; prefer the command unless you are building a Backup client. Everything sent is already encrypted on your machine, and everything returned is still encrypted. The restore endpoints need a recent login.

{% capture backup_api %}
        <thead>
          <tr><th scope="col">Method</th><th scope="col">Endpoint</th><th scope="col">Description</th></tr>
        </thead>
        <tbody>
          <tr><td><code>POST</code></td><td><code>/api/backup/init</code></td><td>Set up Backup for your account, once.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/backup/store</code></td><td>Store a batch of encrypted private keys or .env files. Each entry is versioned; one that matches the latest version is skipped.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/backup/restore/keys</code></td><td>Return your Backup setup and the latest version of every backed-up private key.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/backup/restore/files</code></td><td>List the names of your backed-up .env files.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/backup/restore/file</code></td><td>Return one backed-up .env file.</td></tr>
        </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill design-api-table" content=backup_api %}

## Custom

Builds of Dotenvx with the features you pick. `dotenvx custom` and the installer use these endpoints; prefer them unless you are building your own installer. A custom build needs your login token.

{% capture custom_api %}
        <thead>
          <tr><th scope="col">Method</th><th scope="col">Endpoint</th><th scope="col">Description</th></tr>
        </thead>
        <tbody>
          <tr><td><code>POST</code></td><td><code>/api/install/request</code></td><td>Request a build. Send <code>os</code>, <code>arch</code>, <code>version</code>, and <code>build</code>, the hyphen-separated feature IDs.</td></tr>
          <tr><td><code>POST</code></td><td><code>/api/update/request</code></td><td>Request the latest version of a build.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/install/request/:uid</code></td><td>Check a build request's status.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/install/request/:uid/download</code></td><td>Download the build as <code>dotenvx.tar.gz</code>.</td></tr>
          <tr><td><code>GET</code></td><td><code>/api/install/request/:uid/download.sha256</code></td><td>Return the build's SHA-256 checksum.</td></tr>
        </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill design-api-table" content=custom_api %}

See [Errors](/docs/errors) for Armor error codes and [Events](/docs/events) for activity names recorded by these operations.
