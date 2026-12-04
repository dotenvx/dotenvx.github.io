---
title: "Dotenvx Armor · Hardened Dotenvx"
social_title: "Dotenvx Armor · Hardened Dotenvx"
description: "Hardened Dotenvx–with private keys off device and under guard. Add managed key custody, team access, human approvals, and audit logs to Dotenvx."
image: "/assets/img/og-image-armor.png"
main_title: "Dotenvx Armor ⛨"
main_layout: columns
---

<div class="main-section-columns" markdown="block">

<div markdown="block">

> Hardened Dotenvx–off-device keys, controls for teams and agents.

<p><img class="main-image" src="{{ '/armor.png' | relative_url }}" alt="Black armor with gold trim" width="768" height="620"></p>

[Sign Up](https://armor.dotenvx.com/signup){: data-umami-event="Armor Overview Signup link"} · [Pricing]({{ '/pricing/' | relative_url }})

Starting at $5
{: .main-meta}

## How Armor Works

### Harden

Harden dotenvx by moving private keys off developer devices.

```console
$ dotenvx encrypt
? Choose private key custody
  ⛉ Classic (.env.keys)
❯ ⛨ Armor (Off-device keys)
  … more
```
{: .custody-prompt copy="dotenvx encrypt"}

### Grant

Grant decryption, not possession. Dotenvx retrieves private keys only when an authorized user, agent, or workflow needs them. Decrypt without keeping long-lived private keys on disk.

```console
$ dotenvx armor invite --email teammate@example.com
```
{: copy="dotenvx armor invite --email teammate@example.com"}

### Audit

<style>
.main pre.armor-audit-failure > code { color: light-dark(#b42318, #ff7b72); }
.main pre.armor-audit-failure > code::first-line { color: var(--brand-ink); }
</style>

Armor records each key access request in an audit trail: who or what requested the key, when, and whether access succeeded.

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

Managed key custody, with access you control.
{: .main-meta}

Give teammates, agents, and workloads permission to decrypt without handing out private key files. Your encrypted `.env` stays with your code. Armor holds the private key off-device.
{: .design-paragraph}

Require approval before a protected key is released, audit who requested it and when, and revoke future access when a teammate leaves or a workload is retired.
{: .design-paragraph}

</div>

<div markdown="block">

## Approve access.

Enable Guard on a protected key to require human approval when it is requested. Review the command, device, and location before deciding.

An example request:

| Grant this decryption? | |
| --- | --- |
| Command | `dotenvx run -- npm start` |
| Location | San Francisco, California |
| Device | macOS |
| Decision | Approve or deny |

Guard puts an approval step between a request and access to the key. The app receives its configuration after authorized retrieval and decryption.

[Sign Up](https://armor.dotenvx.com/signup){: data-umami-event="Armor Footer Signup link"} · [Pricing]({{ '/pricing/' | relative_url }})

</div>

</div>
