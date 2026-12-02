---
title: "Dotenvx Armor for Security Professionals"
social_title: "Dotenvx Armor for Security Professionals"
description: "You've encrypted your .env files. Armor controls who gets the key, requires approval, and records access."
image: "/assets/img/og-image-armor.png"
main_title: "Armor ⛨"
main_layout: single
---


> Private keys. Off device. Under guard.

[Try Armor](https://armor.dotenvx.com/signup){: data-umami-event="Armor Overview Signup link"} · [See plans]({{ '/pricing/' | relative_url }})

Armor is managed key custody for encrypted .env files. Keep the encrypted files in Git and the private keys off developer devices. Decide who can use each key, require approval when needed, and see when it was used.

## Armor up in one command

Start with an [encrypted .env file]({{ '/docs/quickstart/' | relative_url }}#encrypt). Once Armor is installed and you’re signed in, run dotenvx armor up from your project directory to move the private key into Armor.

```console
$ dotenvx install --add armor
$ dotenvx armor login
$ dotenvx armor up
```
{: copy="dotenvx install --add armor
dotenvx armor login
dotenvx armor up"}

Run your app as usual:

```console
$ dotenvx run -- npm start
```
{: copy="dotenvx run -- npm start"}

Dotenvx requests the key from Armor at runtime. Armor checks access and any required approval, and records the request.

## Keys move off-device

Use Armored Keys to store private keys in Armor, or Enclaved Keys to keep them on your own infrastructure. Your encrypted `.env` files stay with your code.

The [Armor custody guide]({{ '/docs/custody/armor/' | relative_url }}) covers setup, approvals, and moving keys back to `.env.keys`.

## Grant decryption, not possession

**A teammate needs access.** Give them access through Armor without handing them a private key to keep. Revoke their Armor access when they leave.

**An agent needs a secret.** Require human approval with Guard before a protected key can be used.

**You need to know who used a key.** Audit logs record who accessed it and when. Query those records through the [Armor API]({{ '/docs/api/' | relative_url }}).

Business adds access rules for individual keys and secrets, automation tokens, and longer audit retention. [Compare plans]({{ '/pricing/' | relative_url }}).

[Try Armor](https://armor.dotenvx.com/signup){: data-umami-event="Armor Footer Signup link"} · [See plans]({{ '/pricing/' | relative_url }})
