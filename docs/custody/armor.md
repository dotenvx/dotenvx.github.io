---
main_layout: single
doc_type: custody
title: Armor
main_title: Armor Custody
main_heading_id: armor-
description: Safeguard your private keys in Dotenvx Armor ⛨
permalink: "/docs/custody/armor/"
eyebrow: Custody
eyebrow_href: "/docs/custody/"
mark: Armor
---

## Install

Add Armor to your Dotenvx installation.

{% include v3-requirement.md %}

```console
$ dotenvx install --add armor
```
{: copy="dotenvx install --add armor"}

## Login
{: #log-in}

Log in to your Armor account.

```console
$ dotenvx login
```
{: copy="dotenvx login"}

Sign in on each machine that needs access.

## Encrypt

Encrypt and choose Armor when prompted.

```console
$ dotenvx encrypt
? Choose private key custody
  ⛉ Classic (.env.keys)
❯ ⛨ Armor (Off-device keys)
  … more
```
{: .custody-prompt copy="dotenvx encrypt"}

## Run

When you run your app, Dotenvx gets the private key from Armor and loads your decrypted environment variables.

```console
$ dotenvx run -- node index.js
⟐ injected env (3) from .env (031 F20) via Armor ⛨
```
{: copy="dotenvx run -- node index.js"}

That’s it! Your app now loads encrypted secrets with Armor managing access to the private key.

---

## ML-KEM-768 Enclaved Keys
{: #mlkem768-enclaved-keys}

ML-KEM-768 support for Armor’s Enclaved provisioning flow is targeted for CLI and Node **3.0.0-rc4**. The rc3 releases do not include these client changes.

For a new plaintext .env file, select the algorithm explicitly:

```console
$ dotenvx encrypt --algo mlkem768
```
{: copy="dotenvx encrypt --algo mlkem768"}

Choose **Armor**, then **Enclaved**, and select the platform connection and destination. The client sends `mlkem768` to Armor and checks that the returned public key declares the same algorithm. A mismatch fails with `ALGORITHM_MISMATCH`; it does not silently fall back to secp256k1.

Armor provisions the private key into the selected platform’s secret store. Your app uses that platform-provided key to decrypt locally. This differs from the Armored-key walkthrough above, which retrieves its private key from Armor at startup, and from Armor’s server-side decryption feature.

[Heroku Enclaved example →](/docs/custody/armor/heroku/#mlkem768-enclaved-keys)

Algorithm selection is separate from the format: ML-KEM-768 uses format 3. Changing an existing file from secp256k1 to ML-KEM requires a new keypair and actual re-encryption. See the [ML-KEM-768 format proposal](/docs/encryption-formats/#mlkem768-proposed).

## Armor Commands

{% assign armor_cli_page = site.pages | where: 'url', '/docs/cli/armor/introduction/' | first %}
<ul>
{% for command in armor_cli_page.options %}
<li><a href="{{ command.href | relative_url }}">{{ command.title }}</a></li>
{% endfor %}
</ul>
