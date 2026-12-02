---
title: "Dotenvx Armor for Security Professionals"
social_title: "Dotenvx Armor for Security Professionals"
description: "Add Armor to Dotenvx to manage who can decrypt your secrets. Move keys off developer devices, require approvals, and audit access."
image: "/assets/img/og-image-armor.png"
main_title: "Armor ⛨"
main_layout: single
---

> Private keys. Off device. Under guard.

Add Armor to Dotenvx to manage who can decrypt your secrets.

## Features

- **Key custody.** Move private keys off developer devices. Store Armored Keys in Armor or Enclaved Keys on your own infrastructure.
- **Team access.** Grant and revoke access for teammates and agents.
- **Human approvals.** Require approval with Guard before a protected key can be used.
- **Audit logs.** See who accessed each key and when.
- **API access.** Manage keys, approvals, and audit logs through the [Armor API]({{ '/docs/api/' | relative_url }}).

## Try Armor

From a project with an [encrypted .env file]({{ '/docs/quickstart/' | relative_url }}#encrypt), add Armor and move the private key into it.

```console
$ dotenvx install --add armor
$ dotenvx armor up
```
{: copy="dotenvx install --add armor
dotenvx armor up"}

[Try Armor](https://armor.dotenvx.com/signup){: data-umami-event="Armor Overview Signup link"} · [See plans]({{ '/pricing/' | relative_url }})

Sign in with `dotenvx armor login` if needed, then run your app as usual.

```console
$ dotenvx run -- npm start
```
{: copy="dotenvx run -- npm start"}

Dotenvx requests the key from Armor at runtime. Armor checks access and any required approval, and records the request.

[Full Armor custody guide →]({{ '/docs/custody/armor/' | relative_url }})
