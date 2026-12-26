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

[Buy](https://armor.dotenvx.com/signup){: .main-button .main-button-default rel="nofollow" data-umami-event="Armor Buy link"} <span class="main-pill">$10/mo</span> <span class="main-pill">$100/mo</span>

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

{% comment %}Features and Price hidden for now (Scott, 2026-12-21)
---

## Features

<table class="main-data-table v2-features">
  <tbody>
    <tr><th scope="row">Offboarding</th><td>Remove someone, and their access ends</td></tr>
    <tr><th scope="row">Grants</th><td>Decide who can use each key</td></tr>
    <tr><th scope="row">Guard</th><td>Require approval before a key is released</td></tr>
    <tr><th scope="row">Sync</th><td>Send keys to infra and CI, never a laptop</td></tr>
    <tr><th scope="row">Audit</th><td>Every key request logged, with digests</td></tr>
  </tbody>
</table>

---

## Price

<table class="main-data-table">
  <tbody>
    <tr><th scope="row">Armor ⛨</th><td>1–9 users</td><td>$10/mo</td><td class="main-action"><a href="https://armor.dotenvx.com/signup" data-umami-event="Armor Price Armor Buy link">Buy</a></td></tr>
    <tr><th scope="row">Armor Heavy ⛨</th><td>10+ users</td><td>$100/mo</td><td class="main-action"><a href="https://armor.dotenvx.com/signup" data-umami-event="Armor Price Heavy Buy link">Buy</a></td></tr>
  </tbody>
</table>

14-day free trial

{% endcomment %}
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
