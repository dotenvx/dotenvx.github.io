---
title: "Dotenvx Armor for Security Professionals"
social_title: "Dotenvx Armor for Security Professionals"
description: "Dotenvx for security professionals. Add managed key custody, team access, human approvals, and audit logs to Dotenvx."
image: "/assets/img/og-image-armor.png"
main_title: "Dotenvx Armor ⛨"
main_layout: columns
---

<div class="main-section-columns" markdown="block">

<div markdown="block">

> Dotenvx for security professionals.

<p><img class="main-image" src="{{ '/assets/img/armor-hero.png' | relative_url }}" alt="Steel Armor shield with a raised cross and yellow dotenvx. armored. lettering" width="768" height="307"></p>

[Sign Up](https://armor.dotenvx.com/signup){: data-umami-event="Armor Overview Signup link"} · [Pricing]({{ '/pricing/' | relative_url }})

Private keys. Off device. Under guard.
{: .main-meta}

Add Armor to Dotenvx to control access to your organization’s private keys, require human approval, and audit access. Your encrypted .env files stay with your code.

## Usage

### Armor Up

Start with an [encrypted .env file]({{ '/docs/quickstart/' | relative_url }}#encrypt). Install Armor, then move your private key into it. Sign in with dotenvx login if prompted.

```console
$ dotenvx install --add armor
$ dotenvx armor up
◈ moved private key from .env.keys to Armor for .env (039 D06)
```
{: copy="dotenvx install --add armor
dotenvx armor up"}

### Commit

Commit the encrypted .env with your code. Keep .env.keys out of Git.

```console
$ git add -f .env
$ git commit -m "encrypt .env"
```
{: copy='git add -f .env
git commit -m "encrypt .env"'}

### Ship

Run your app as usual.

```console
$ dotenvx run -- npm start
⟐ injected env (3) from .env (031 F20) via Armor ⛨
```
{: copy="dotenvx run -- npm start"}

Dotenvx authenticates to Armor, retrieves the Armored private key subject to its access settings, and decrypts your configuration before starting the app.

[Full Armor custody guide →]({{ '/docs/custody/armor/' | relative_url }})

</div>

<div markdown="block">

## Features

- **Key custody.** Move private keys off developer devices and into Armor.
- **Team access.** Grant and revoke access for teammates and agents.
- **Human approvals.** Require approval with Guard before a protected key can be used.
- **Audit logs.** Inspect key-access requests and their outcomes.
- **API access.** Manage key access, Guard settings, and audit queries through the [Armor API]({{ '/docs/api/' | relative_url }}).
- **Deployment options.** Use Armored Keys or provision Enclaved Keys into your platform’s secret store.

### Approve access with Guard

Enable Guard on a protected key to require human approval when it is requested. Review the command, device, and location associated with the request before approving or denying it.

An example approval request:

| Detail | Value |
| --- | --- |
| Command | `dotenvx run -- npm start` |
| Device | macOS |
| Location | San Francisco, California |
| Decision | Approve or deny |

### Trace key access

Use the audit log to investigate which credential requested a key, when the request occurred, and whether it succeeded. Query activity by team, user, or key through the API.

For example, a successful Armored workload startup produces a key-access record with these fields. Values below are illustrative.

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

For automation, the token identifies the credential used. For a human session, use the associated user and device context to investigate access.

[Armor API reference →]({{ '/docs/api/' | relative_url }})

</div>

<div markdown="block">

## Deployment and Key Custody

{% include components/keysee-viewer.html public_key="03c969504ab3c95c2873cab950575d874b061f4582186971c740dc60b27e87de7f" %}

Choose where the private key lives and how your workload gets access to it.

### Armored Keys

Armor stores the private key. Your workload authenticates with an Armor token, and Dotenvx retrieves the key before starting the app. Access settings and configured Guard approvals apply to that request, which Armor records in its audit log.

A new process needs access to Armor to retrieve its key. An already-running app keeps the environment loaded at startup. Revoking access prevents future authorized retrievals; it does not erase values already loaded into a process.

### Enclaved Keys

Armor can provision a private key into your deployment platform’s secret store. The platform supplies it to your workload, and Dotenvx decrypts locally.

With the platform key configured, startup can proceed without retrieving a key from Armor. Local decryption follows the platform’s access controls and does not produce a per-startup Armor approval or key-access event.

### From CI to production

With an Armored deployment, CI can build and publish an image containing the encrypted .env.production without receiving the production private key. The running service uses its Armor automation token to retrieve the key at startup.

Our AWS ECS guide walks through the container image, Secrets Manager token injection, task execution role, startup check, matching audit event, and behavior during an Armor outage.

[Deploy Armor on AWS ECS →]({{ '/docs/custody/armor/aws-ecs/' | relative_url }})

### Plans

Member includes managed keys, human approvals, and audit history. Business adds access rules for individual keys and secrets, automation tokens, and longer audit retention.

[Sign Up](https://armor.dotenvx.com/signup){: data-umami-event="Armor Footer Signup link"} · [Pricing]({{ '/pricing/' | relative_url }})

</div>

</div>
