---
title: "Dotenvx Armor · Keys off laptops, access you can end"
social_title: "Dotenvx Armor · Keys off laptops, access you can end"
description: "Armor holds your Dotenvx private keys. Keys stay off laptops, and access ends when someone leaves. Offboarding, grants, approvals, sync, and audit logs."
image: "/assets/img/og-image-armor.png"
main_title: "Dotenvx Armor ⛨"
main_layout: single
code_highlighting: true
---

> Keys stay off laptops, and access ends when someone leaves.

<p><img class="main-image" src="{{ '/armor.png' | relative_url }}" alt="Black armor with gold trim" width="768" height="620"></p>

$100/mo · [Sign up](https://armor.dotenvx.com/signup){: data-umami-event="Armor Overview Signup link"}

---

## Usage

```console
$ dotenvx encrypt --custody armor
$ dotenvx armor up
$ dotenvx run -- yourapp
```
{: copy="dotenvx encrypt --custody armor
dotenvx armor up
dotenvx run -- yourapp"}

Encrypt new keys straight into Armor, or move existing keys in with `armor up`. Your app gets its key from Armor at runtime.

---

## Features

**Offboarding**  
Remove someone, and their access ends. No key files to chase down.

**Grants**  
Decide who can use which key, so each environment has its own access list.

**Guard**  
Require a person’s approval before a key is released.

**Sync**  
Send keys to your infra and CI without them touching a laptop.

**Audit**  
Every key request is logged, with daily and weekly digests.

---

## Trust

**Security**  
A leaked repo isn’t a leaked secret, and a stolen laptop holds no keys. AES-256-GCM · ML-KEM post-quantum (experimental)

**Custody**  
You hold the encrypted files. Armor holds the key, and only for as long as you say.

**Trust Center**  
Security controls and policies. [Visit →](/trust/){: target="_blank" rel="noopener"}

[Sign up](https://armor.dotenvx.com/signup){: data-umami-event="Armor bottom Signup link"}
