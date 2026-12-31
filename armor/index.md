---
title: "Dotenvx Armor · Heavy Metal Security–Hardened Dotenvx"
social_title: "Dotenvx Armor · Heavy Metal Security–Hardened Dotenvx"
description: "Your secrets stay yours. We just guard the keys."
image: "/assets/img/og-image-armor.png"
main_title: "Armor ⛨"
main_pill: "$10/mo"
main_heading_id: armor
main_layout: single
code_highlighting: true
---

> Heavy Metal Security–Hardened Dotenvx

<p><img class="main-image" src="{{ '/armor.png' | relative_url }}" alt="Black armor with gold trim" width="768" height="620"></p>

[Start Trial](https://app.dotenvx.com/new/team){: .main-button .main-button-default rel="nofollow" data-umami-event="Armor Start Trial link"}

For software teams.

<a href="{{ '/trust/' | relative_url }}" data-umami-event="Armor SOC 2 badge"><img src="{{ '/assets/img/aicpa-soc2.svg' | relative_url }}" alt="AICPA SOC 2 Type II" width="48" height="48"></a>

---

## Usage

```console
$ dx encrypt
$ dx armor up
$ dx run -- yourapp
```
{: copy="dx encrypt
dx armor up
dx run -- yourapp"}

Encrypt, then move keys into Armor with `armor up`. Your app gets its key from Armor at runtime.

---

## Features

<style>
  .main .armor-feature-table .design-table { table-layout: fixed; }
  .main .armor-feature-table tbody th { font-weight: 400; }
  .main .armor-feature-table .design-table-cell--center { text-align: center; }
  .main .armor-feature-table .design-check-mark { width: 14px; height: 14px; }
</style>

{% capture yes %}{% include components/design-check.html tone="success" size="sm" label="Included" %}{% endcapture %}

{% capture armor_features_0 %}
  <colgroup>
    <col style="width: 44%">
    <col style="width: 28%">
    <col style="width: 28%">
  </colgroup>
  <thead>
    <tr>
      <th scope="col">Plan</th>
      <th scope="col" class="design-table-cell--center">Armor</th>
      <th scope="col" class="design-table-cell--center">Armor Heavy</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th scope="row">People</th>
      <td class="design-table-cell--center">Up to 9</td>
      <td class="design-table-cell--center">10+</td>
    </tr>
    <tr>
      <th scope="row">Price</th>
      <td class="design-table-cell--center">$10/mo</td>
      <td class="design-table-cell--center">$100/mo</td>
    </tr>
    <tr>
      <th scope="row">Human approval</th>
      <td class="design-table-cell--center"><span aria-label="Not included">—</span></td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Remote decryption</th>
      <td class="design-table-cell--center"><span aria-label="Not included">—</span></td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
  </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill armor-feature-table" content=armor_features_0 %}

### Access & Identity

{% capture armor_features_1 %}
  <colgroup>
    <col style="width: 44%">
    <col style="width: 28%">
    <col style="width: 28%">
  </colgroup>
  <thead>
    <tr>
      <th scope="col">Feature</th>
      <th scope="col" class="design-table-cell--center">Armor</th>
      <th scope="col" class="design-table-cell--center">Armor Heavy</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th scope="row">Team access</th>
      <td class="design-table-cell--center">{{ yes }}</td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Offboarding</th>
      <td class="design-table-cell--center">{{ yes }}</td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Role-based access</th>
      <td class="design-table-cell--center">{{ yes }}</td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Per-key access rules</th>
      <td class="design-table-cell--center">{{ yes }}</td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Automation tokens</th>
      <td class="design-table-cell--center">{{ yes }}</td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
  </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill armor-feature-table" content=armor_features_1 %}

### Security

{% capture armor_features_2 %}
  <colgroup>
    <col style="width: 44%">
    <col style="width: 28%">
    <col style="width: 28%">
  </colgroup>
  <thead>
    <tr>
      <th scope="col">Feature</th>
      <th scope="col" class="design-table-cell--center">Armor</th>
      <th scope="col" class="design-table-cell--center">Armor Heavy</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th scope="row">Armored keys</th>
      <td class="design-table-cell--center">Unlimited</td>
      <td class="design-table-cell--center">Unlimited</td>
    </tr>
    <tr>
      <th scope="row">Keys in your own cloud</th>
      <td class="design-table-cell--center">{{ yes }}</td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Sync keys to infrastructure and CI</th>
      <td class="design-table-cell--center">{{ yes }}</td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
  </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill armor-feature-table" content=armor_features_2 %}

### Auditability

{% capture armor_features_3 %}
  <colgroup>
    <col style="width: 44%">
    <col style="width: 28%">
    <col style="width: 28%">
  </colgroup>
  <thead>
    <tr>
      <th scope="col">Feature</th>
      <th scope="col" class="design-table-cell--center">Armor</th>
      <th scope="col" class="design-table-cell--center">Armor Heavy</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th scope="row">Audit logs</th>
      <td class="design-table-cell--center">{{ yes }}</td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Audit retention</th>
      <td class="design-table-cell--center">90 days</td>
      <td class="design-table-cell--center">90 days</td>
    </tr>
    <tr>
      <th scope="row">Weekly email digests</th>
      <td class="design-table-cell--center">{{ yes }}</td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
  </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill armor-feature-table" content=armor_features_3 %}

### Support

{% capture armor_features_4 %}
  <colgroup>
    <col style="width: 44%">
    <col style="width: 28%">
    <col style="width: 28%">
  </colgroup>
  <thead>
    <tr>
      <th scope="col">Feature</th>
      <th scope="col" class="design-table-cell--center">Armor</th>
      <th scope="col" class="design-table-cell--center">Armor Heavy</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th scope="row">Ticket support</th>
      <td class="design-table-cell--center">{{ yes }}</td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
  </tbody>
{% endcapture %}
{% include components/design-table.html class="design-table-wrap--fill armor-feature-table" content=armor_features_4 %}

[Start Trial](https://app.dotenvx.com/new/team){: .main-button .main-button-default rel="nofollow" data-umami-event="Armor Features Start Trial link"} · 14-day free trial

---

## Trust

**Custody**  
You hold the encrypted files, Armor holds the key. A thief needs both. Armor never stores your secrets. Vaults do.

**Security**  
A leaked repo isn’t a leaked secret, and a stolen laptop holds no keys. secp256k1, the same curve as Bitcoin, with AES-256-GCM.

**SOC 2 Type II**  
Dotenvx is SOC 2 Type II certified. Request the report and review our controls and policies in the [Trust Center](/trust/){: target="_blank" rel="noopener"}.

---

## Screenshots

<p><a href="{{ '/assets/img/screenshots/armor/fortress.gif' | relative_url }}?v2"><img class="main-image" src="{{ '/assets/img/screenshots/armor/fortress.gif' | relative_url }}?v2" alt="The Dotenvx Armor page: a castle builds itself as keys and people are added, ending at 9 keys, 5 people and 40 days guarded." width="1000" height="1424" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/armor/key.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/armor/key.png' | relative_url }}" alt="One key in Armor: its public key, who has access, and its custody in Armor, Vercel, GitHub Actions and AWS Secrets Manager." width="2000" height="2848" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/armor/claude.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/armor/claude.png' | relative_url }}?v6" alt="Claude asked to show my Dotenvx armor: the team drawn as a castle, a tower for each of 5 people, with 9 keys guarded for 40 days." width="2000" height="2848" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/armor/claude-code.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/armor/claude-code.png' | relative_url }}" alt="Claude Code asked to show my dotenvx armor: a chart in the terminal of keys guarded by Armor, growing from 2 to 9 in 40 days, and a table of how many keys each of 5 people can use." width="2000" height="2848" loading="lazy"></a></p>

[Connect Claude, ChatGPT or Codex →](/docs/mcp/)
