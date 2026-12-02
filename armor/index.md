---
title: "Dotenvx Armor · Hardened Dotenvx"
social_title: "Dotenvx Armor · Hardened Dotenvx"
description: "Hardened Dotenvx—with private keys off device and under guard. Add managed key custody, team access, human approvals, and audit logs to Dotenvx."
image: "/assets/img/og-image-armor.png"
main_title: "Dotenvx Armor ⛨"
main_layout: columns
---

<div class="main-section-columns" markdown="block">

<div markdown="block">

> Hardened Dotenvx—off-device keys, controlled access for teams and agents.

[Sign Up](https://armor.dotenvx.com/signup){: data-umami-event="Armor Overview Signup link"} · [Pricing]({{ '/pricing/' | relative_url }})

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

Grant decryption, not possession. Dotenvx retrieves private keys only when an authorized workflow needs them and uses them in memory. Developers, workloads, and agents can decrypt without keeping long-lived private keys on disk.

```console
$ dotenvx armor invite --email teammate@example.com
```
{: copy="dotenvx armor invite --email teammate@example.com"}

### Audit

Dotenvx authenticates to Armor, retrieves the key subject to its access settings, and decrypts configuration before starting your app. Armor records each key access request in an audit trail: who or what requested the key, when, and whether access succeeded.

```console
$ dotenvx run -- npm start
⟐ injected env (3) from .env (031 F20) via Armor ⛨
```
{: copy="dotenvx run -- npm start"}

A successful key retrieval by a workload using an automation token produces an event like this:

```json
{
  "name": "keypair/access",
  "outcome": "success",
  "metadata": {
    "endpoint": "/api/armor/keyring",
    "public_key": "<production-public-key>",
    "access_token_short": "<token-prefix>"
  },
  "occurred_at": "2026-12-02T12:00:00Z"
}
```
{: copy="false"}

[Full Armor custody guide →]({{ '/docs/custody/armor/' | relative_url }})

## Keys Off-Device

Managed key custody, with access you control.
{: .main-meta}

Dotenvx separates the encrypted file from the key. Armor lets you control who can retrieve that key without handing out permanent copies. You can require approval, record the request, or revoke future access.

Dotenvx separates the key from the file. Armor separates access from possession.

</div>

<div markdown="block">

## Keys move off-device.

Your encrypted .env stays in Git. Its private key lives in Armor. Teammates and agents request access when they need it, without distributing .env.keys files across your organization.

{% include components/keysee-viewer.html public_key="03c969504ab3c95c2873cab950575d874b061f4582186971c740dc60b27e87de7f" %}

---

## Security controls

- **Key custody.** Move private keys off developer devices and into Armor.
- **Team access.** Grant and revoke access for teammates and agents. Business adds rules for individual keys and secrets.
- **Human approvals.** Require approval with Guard before a protected key can be used.
- **Audit logs.** Inspect key-access requests, the credentials used, and their outcomes.
- **API access.** Manage key access, Guard settings, and audit queries through the [Armor API]({{ '/docs/api/' | relative_url }}).
- **Deployment options.** Use Armored Keys or provision Enclaved Keys into your platform’s secret store.

### Investigate access

An Armored key request produces a key-access event. Review when it happened, which key was requested, and whether access succeeded. For automation, the token prefix identifies the credential used.

[Audit API reference →]({{ '/docs/api/' | relative_url }}#logs)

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

## Questions before you buy

### Is Armor a paid addition to Dotenvx?

Yes. Dotenvx is free and open source. Add Armor for managed key custody, approvals, team access, and audit history.

### Which plan do I need?

Member includes unlimited keys, human approvals, and a 5-day trial. Business adds access rules for individual keys and secrets, automation tokens, and longer audit retention.

[Compare plans →]({{ '/pricing/' | relative_url }})

### Can I use it in production?

Yes. An Armored workload uses an automation token to retrieve its key at startup. CI can build and publish an image containing encrypted configuration without receiving that private key. Automation tokens require Business.

You can also provision an Enclaved Key into your platform’s secret store. Local decryption uses the platform-held key and does not produce a per-startup Armor approval or key-access event.

[Deploy Armor on AWS ECS →]({{ '/docs/custody/armor/aws-ecs/' | relative_url }})

### What happens if Armor is unavailable?

An already-running app keeps its loaded environment. A new Armored process needs Armor to retrieve its key. With no other key source, `--strict` stops startup if retrieval fails. Plan Guard approval timing alongside deployments and restarts.

Revoking access prevents future authorized retrievals. It does not erase keys copied earlier or secrets already loaded into a running process.

[Sign Up](https://armor.dotenvx.com/signup){: data-umami-event="Armor Footer Signup link"} · [Pricing]({{ '/pricing/' | relative_url }})

</div>

</div>
