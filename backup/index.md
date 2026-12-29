---
title: "Dotenvx Backup · Bulletproof Backup–Recoverable Dotenvx"
social_title: "Dotenvx Backup · Bulletproof Backup–Recoverable Dotenvx"
main_title: "Dotenvx Backup ✛︎"
description: "An end-to-end encrypted copy of your private keys. Only you can decrypt it."
permalink: /backup/
main_layout: single
code_highlighting: true
---

> Bulletproof Backup–Recoverable Dotenvx

<p><img class="main-image" src="{{ '/backup.png' | relative_url }}" alt="BACKUP ✚" width="768" height="150"></p>

<button type="button" class="main-button" disabled>Coming Soon</button> <span class="main-pill">$1/mo</span>

For individuals.

<a href="{{ '/trust/' | relative_url }}" data-umami-event="Backup SOC 2 badge"><img src="{{ '/assets/img/aicpa-soc2.svg' | relative_url }}" alt="AICPA SOC 2 Type II" width="48" height="48"></a>

---

## Usage

```console
$ dx backup
```
{: copy="dx backup"}

Backs up your private keys with end-to-end encryption. Only you can decrypt them.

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
      <th scope="row">Private key backup</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Automatic backup of new private keys</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Plain .env file backup</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Restore on a new machine</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">End-to-end encryption</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Double-wrapped encryption</th>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Elliptic curve encryption</th>
      <td class="design-table-cell--center">secp256k1</td>
    </tr>
    <tr>
      <th scope="row">Post-quantum encryption</th>
      <td class="design-table-cell--center">ML-KEM-768</td>
    </tr>
    <tr>
      <th scope="row">Password hardening</th>
      <td class="design-table-cell--center">Argon2id (1 GiB)</td>
    </tr>
    <tr>
      <th scope="row">Password stored or transmitted</th>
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

<p><a href="{{ '/assets/img/screenshots/backup/1-agent-cleanup.png' | relative_url }}?v2" data-main-panels="An agent cleaning up a repo deletes 6 untracked files, then says sorry for deleting the secrets|dotenvx run can’t find the .env file|dotenvx restore brings back 9 private keys and .env|Agents happen. Backup ✛ $1/mo"><img class="main-image" src="{{ '/assets/img/screenshots/backup/1-agent-cleanup.png' | relative_url }}?v2" alt="An agent cleaning up a repo deletes 6 untracked files and says sorry, dotenvx can't find the .env file, and dotenvx restore brings back the private keys and .env. Agents happen. Backup ✛ $1/mo." width="2400" height="1260" loading="lazy"></a></p>
