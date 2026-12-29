---
title: "Dotenvx Armor · Heavy Metal Security–Hardened Dotenvx"
social_title: "Dotenvx Armor · Heavy Metal Security–Hardened Dotenvx"
description: "Armor never sees your secrets. You hold the encrypted files, Armor holds the key, and access ends when someone leaves."
image: "/assets/img/og-image-armor.png"
main_title: "Dotenvx Armor ⛨"
main_layout: single
code_highlighting: true
---

> Heavy Metal Security–Hardened Dotenvx

<p><img class="main-image" src="{{ '/armor.png' | relative_url }}" alt="Black armor with gold trim" width="768" height="620"></p>

[Start Trial](https://armor.dotenvx.com/signup){: .main-button .main-button-default rel="nofollow" data-umami-event="Armor Start Trial link"} <span class="main-pill">$10/mo</span>

For software teams.

<a href="{{ '/trust/' | relative_url }}" data-umami-event="Armor SOC 2 badge"><img src="{{ '/assets/img/aicpa-soc2.svg' | relative_url }}" alt="AICPA SOC 2 Type II" width="48" height="48"></a>

---

## Usage

```console
$ dotenvx encrypt
$ dotenvx armor up
$ dotenvx run -- yourapp
```
{: copy="dotenvx encrypt
dotenvx armor up
dotenvx run -- yourapp"}

Encrypt, then move keys into Armor with `armor up`. Your app gets its key from Armor at runtime.

---

## Features

The same security features on both plans. Choose by team size.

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
      <td class="design-table-cell--center">1–9</td>
      <td class="design-table-cell--center">10+</td>
    </tr>
    <tr>
      <th scope="row">Price</th>
      <td class="design-table-cell--center">$10/mo</td>
      <td class="design-table-cell--center">$100/mo</td>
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
      <th scope="row">Guard keys (human approval)</th>
      <td class="design-table-cell--center">{{ yes }}</td>
      <td class="design-table-cell--center">{{ yes }}</td>
    </tr>
    <tr>
      <th scope="row">Enclaved keys</th>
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

[Start Trial](https://armor.dotenvx.com/signup){: .main-button .main-button-default rel="nofollow" data-umami-event="Armor Features Start Trial link"} · 14-day free trial

---

## Trust

**Custody**  
Armor never sees your secrets. You hold the encrypted files, Armor holds the key. A thief needs both.

**Security**  
A leaked repo isn’t a leaked secret, and a stolen laptop holds no keys. secp256k1, the same curve as Bitcoin, with AES-256-GCM.

**SOC 2 Type II**  
Dotenvx is SOC 2 Type II certified. Request the report and review our controls and policies in the [Trust Center](/trust/){: target="_blank" rel="noopener"}.

---

## Screenshots

<p><a href="{{ '/assets/img/screenshots/armor/1-keypairs.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/armor/1-keypairs.png' | relative_url }}" alt="Armor keypairs list showing each key and the team members with access" width="2000" height="1128" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/armor/2-team-member.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/armor/2-team-member.png' | relative_url }}" alt="Armor team member page with a checkbox for each key the member can use" width="2000" height="1608" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/armor/3-key-access.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/armor/3-key-access.png' | relative_url }}" alt="Armor key page showing the private key held in Armor and per-member access" width="2000" height="1368" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/armor/4-approve.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/armor/4-approve.png' | relative_url }}" alt="Armor approve page with a pending key request and Approve and Reject buttons" width="2000" height="1016" loading="lazy"></a></p>

<p><a href="{{ '/assets/img/screenshots/armor/5-logs.png' | relative_url }}"><img class="main-image" src="{{ '/assets/img/screenshots/armor/5-logs.png' | relative_url }}" alt="Armor logs page listing key access events by team member" width="2000" height="1496" loading="lazy"></a></p>
