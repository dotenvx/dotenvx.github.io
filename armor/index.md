---
title: "Dotenvx Armor · Keys off laptops, access you can end"
social_title: "Dotenvx Armor · Keys off laptops, access you can end"
description: "Armor holds your Dotenvx private keys. Teammates, agents, and deploys get permission to decrypt, not a key file. Offboarding, human approval, audit logs, and keys enclaved in your own cloud."
image: "/assets/img/og-image-armor.png"
main_title: "Dotenvx Armor ⛨"
main_layout: columns
---

<div class="main-section-columns" markdown="block">

<div markdown="block">

> Keys stay off laptops, and access ends when someone leaves.

<p><img class="main-image" src="{{ '/armor.png' | relative_url }}" alt="Black armor with gold trim" width="768" height="620"></p>

[Sign Up](https://armor.dotenvx.com/signup){: data-umami-event="Armor Overview Signup link"}

Pricing is changing. Talk to us at [support@dotenvx.com](mailto:support@dotenvx.com).
{: .main-meta}

Armor holds your private keys. Teammates, agents, and deploys get permission to decrypt, not a key file to pass around. Your encrypted .env stays in Git with your code.
{: .design-paragraph}

## How Armor Works

### Log in

```console
$ dotenvx login
```
{: copy="dotenvx login"}

Armor is included in every Dotenvx install. Sign in on each machine that needs access.

### Encrypt

```console
$ dotenvx encrypt --custody armor
◈ encrypted .env (031 F20) — private key stored in Armor ⛨
```
{: copy="dotenvx encrypt --custody armor"}

The private key goes to Armor instead of your laptop. Already have keys? Move them with `dotenvx armor up`.

### Run

```console
$ dotenvx run -- npm start
⟐ injected env (3) from .env (031 F20) — private key stored in Armor ⛨
```
{: copy="dotenvx run -- npm start"}

Dotenvx asks Armor for the key at startup, decrypts, and injects your secrets. The private key is not written to disk.

### Audit

<style>
.main pre.armor-audit-failure > code { color: light-dark(#b42318, #ff7b72); }
.main pre.armor-audit-failure > code::first-line { color: var(--brand-ink); }
</style>

Armor records each key access request in an audit trail: who or what requested the key, when, and whether access succeeded. Daily and weekly digests summarize it by email.

If Dotenvx can’t retrieve the key from Armor, strict mode stops the app before it starts.

```console
$ dotenvx run --strict -- npm start
☠ [DECRYPTION_FAILED] could not decrypt DATABASE_URL. fix: [https://github.com/dotenvx/dotenvx/issues/757]
```
{: .armor-audit-failure copy="dotenvx run --strict -- npm start"}

Here’s the corresponding `cli/run` event, simplified:

```json
{
  "name": "cli/run",
  "occurred_at": "2026-12-04T02:25:44Z",
  "outcome": "unsuccessful",
  "metadata": {
    ...
  }
}
```
{: copy="false"}

</div>

<div markdown="block">

## Access, Not Possession

Remove a teammate, and their access ends.
{: .main-meta}

Invite teammates from your terminal. They get permission to decrypt, never a copy of the key. When someone leaves, remove them from the team and their future key access ends, with no key files to chase down. Grant or revoke one person’s access to one key when you need finer control.
{: .design-paragraph}

```console
$ dotenvx armor invite --email teammate@example.com
```
{: copy="dotenvx armor invite --email teammate@example.com"}

## Guard

Approve before a key is released.
{: .main-meta}

Turn on Guard for a key, and each new request for it waits for a person to approve or deny it. Use it for production keys and for agents that should not decrypt on their own.
{: .design-paragraph}

## Contain

Decrypt without revealing the key.
{: .main-meta}

Turn on Contain for a key, and Armor decrypts on its side. Dotenvx sends ciphertext and gets back values, the private key is never sent to devices at runtime, and it can’t be revealed in the dashboard.
{: .design-paragraph}

## Enclaved Keys

Or keep the key in your own cloud.
{: .main-meta}

Armor can generate a private key directly into AWS, Cloudflare, GitHub Actions, Heroku, Vercel, or Hatchbox. Armor keeps only the public key; the private key lives only in the service you chose.
{: .design-paragraph}

## Sync

Send secrets where your apps run.
{: .main-meta}

Sync managed secrets to AWS Parameter Store or Secrets Manager, Vercel, Cloudflare, Heroku, GitHub Actions, and Hatchbox from one place.
{: .design-paragraph}

## Post-Quantum Ready

ML-KEM-768 keys work with Armor.
{: .main-meta}

Encrypt with `--algorithm mlkem768` and move keys in and out with `armor up` and `armor down`. Contain works with them too.
{: .design-paragraph}

</div>

</div>
