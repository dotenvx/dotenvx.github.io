---
title: "Dotenvx Backup · Bulletproof Backup–Recoverable Dotenvx"
social_title: "Dotenvx Backup · Bulletproof Backup–Recoverable Dotenvx"
main_title: "Backup ✛︎"
main_pill: "$1/mo"
main_heading_id: backup
description: "An end-to-end encrypted copy of your private keys. Only you can decrypt it."
permalink: /backup/
main_layout: single
code_highlighting: true
---

> Bulletproof Backup–Recoverable Dotenvx

<p><a href="https://backup.dotenvx.com" rel="nofollow" data-umami-event="Backup Hero link"><img class="main-image" src="{{ '/assets/img/screenshots/backup/page.png' | relative_url }}?v3" alt="The Dotenvx Backup page: a graph of keys and files backed up over time, the latest backups, and the restore command." width="2000" height="2848"></a></p>

[Buy](https://backup.dotenvx.com){: .main-button .main-button-default rel="nofollow" data-umami-event="Backup Buy link"}

For individuals.

<a href="{{ '/trust/' | relative_url }}" data-umami-event="Backup SOC 2 badge"><img src="{{ '/assets/img/aicpa-soc2.svg' | relative_url }}" alt="AICPA SOC 2 Type II" width="48" height="48"></a>

---

## Usage

```console
$ dx backup
```
{: copy="dx backup"}

Backs up your private keys and `.env` files with end-to-end encryption. Only you can decrypt them.

---

## Features

Your backups are yours alone. Not even Dotenvx can decrypt them.

<style>
  .main .backup-feature-table .design-table { table-layout: fixed; }
  .main .backup-feature-table tbody th { font-weight: 400; }
  .main .backup-feature-table .design-table-cell--center { text-align: center; }
  .main .backup-feature-table .design-check-mark { width: 14px; height: 14px; }
</style>

{% capture yes %}{% include components/design-check.html tone="success" size="sm" label="Included" %}{% endcapture %}

{% capture backup_features %}
  <colgroup>
    <col style="width: 62%">
    <col style="width: 38%">
  </colgroup>
  <thead>
    <tr>
      <th scope="col">Feature</th>
      <th scope="col" class="design-table-cell--center">Backup</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th scope="row">Private keys</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">.env files, encrypted or plain</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">New private keys, automatically</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Restore on a new machine</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Never overwrites your .env</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">End-to-end encryption</th>
      <td class="design-table-cell--center">secp256k1 +<br>ML-KEM-768</td>
    </tr>
    <tr>
      <th scope="row">Post-quantum</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Password hardening</th>
      <td class="design-table-cell--center">Argon2id (1 GiB)</td>
    </tr>
    <tr>
      <th scope="row">Password stored or sent</th>
      <td class="design-table-cell--center">Never</td>
    </tr>
  </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill backup-feature-table" content=backup_features %}

---

## Recovery for a Dollar

Only your private keys can decrypt your secrets. If you or your AI agent accidentally delete those keys, your secrets are gone for good.

For $1/mo, Backup keeps an end-to-end encrypted copy. On a new machine, enter your password and you're back.

---

## Screenshots

<p><a href="{{ '/assets/img/screenshots/backup/restore.gif' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/backup/restore.gif' | relative_url }}" alt="An agent asked to clean up a repo deletes four .env files and says sorry. The app can't find its .env file, then dx restore brings back the private keys and every .env file, and the app runs again." width="1000" height="1424" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/backup/claude-code.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/backup/claude-code.png' | relative_url }}" alt="Claude Code asked to show my dotenvx backup: a chart in the terminal of keys and files backed up, growing from 9 to 37 in 40 days, how to back up more and restore, and the latest ones." width="2000" height="2848" loading="lazy"></a></p>
