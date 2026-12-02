---
title: "Dotenvx Armor for Security Professionals"
social_title: "Dotenvx Armor for Security Professionals"
description: "Add Armor to Dotenvx to manage who can decrypt your secrets. Move keys off developer devices, require approvals, and audit access."
image: "/assets/img/og-image-armor.png"
main_title: "Dotenvx Armor ⛨"
main_layout: two-columns
---

<div class="main-section-columns" markdown="block">

<div markdown="block">

> Private keys. Off device. Under guard.

Turn your .env private keys into Armored Keys. Keep them off developer devices and give your team access to decrypt without handing out key files.

## Usage

### Armor Up

Start with an [encrypted .env file]({{ '/docs/quickstart/' | relative_url }}#encrypt). Install Armor, then move your private key into it. Sign in with dotenvx login if prompted.

```console
$ dotenvx install --add armor
$ dotenvx armor up
```
{: copy="dotenvx install --add armor
dotenvx armor up"}

### Commit

Commit the encrypted .env with your code. Keep .env.keys out of Git.

```console
$ git add .env
$ git commit -m "encrypt .env"
```
{: copy='git add .env
git commit -m "encrypt .env"'}

### Ship

Run your app as usual.

```console
$ dotenvx run -- npm start
⟐ injected env (3) from .env (031 F20) via Armor ⛨
```
{: copy="dotenvx run -- npm start"}

Dotenvx requests the key from Armor at runtime. Armor checks access and any required approval, and records the request.

[Try Armor](https://armor.dotenvx.com/signup){: data-umami-event="Armor Overview Signup link"} · [See plans]({{ '/pricing/' | relative_url }})

[Full Armor custody guide →]({{ '/docs/custody/armor/' | relative_url }})

</div>

<div markdown="block">

## Features

An Armored Key is a private key kept in Armor. Your encrypted .env stays in Git. When Dotenvx needs to decrypt it, Armor checks who’s asking, enforces any required approval, and logs the request.

- **Key custody.** Keep Armored Keys in Armor or use Enclaved Keys on your own infrastructure.
- **Team access.** Grant and revoke access for teammates and agents.
- **Human approvals.** Require approval with Guard before a protected key can be used.
- **Audit logs.** See who accessed each key and when.
- **API access.** Manage keys, approvals, and audit logs through the [Armor API]({{ '/docs/api/' | relative_url }}).

</div>

</div>
