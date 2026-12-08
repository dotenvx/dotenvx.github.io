---
title: "Dotenvx Backup · Bulletproof Backup–Recoverable Dotenvx"
social_title: "Dotenvx Backup · Bulletproof Backup–Recoverable Dotenvx"
main_title: "Dotenvx Backup"
description: "Lose your laptop, not your secrets. Dotenvx Backup keeps your keys backed up where only you can read them."
permalink: /backup/
main_layout: single
code_highlighting: true
waitlist_product: backup
---

> Bulletproof Backup–Recoverable Dotenvx

{% assign backup_image = site.static_files | where: "path", "/backup.png" | first %}{% if backup_image %}
<p><img class="main-image" src="{{ '/backup.png' | relative_url }}" alt="Black steel shield with brass trim and bullets lodged in it" width="768" height="540"></p>
{% endif %}

```console
$ dotenvx backup
```
{: copy="dotenvx backup"}

$1/mo · [Sign up](#early-access){: data-waitlist-open="backup" data-umami-event="Backup Signup link"}

{% include components/waitlist-signup.html product="backup" label="Dotenvx Backup" modal=true %}
