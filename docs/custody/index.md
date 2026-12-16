---
title: Custody
main_layout: single
code_highlighting: true
description: Choose how to safeguard your private keys
keep_description_period: true
permalink: "/docs/custody/"
eyebrow: Docs
eyebrow_href: "/docs/introduction/"
mark: Custody
options:
- title: Keyring
  href: "/docs/custody/keyring/"
- title: Armor ⛨
  href: "/docs/custody/armor/"
- title: ".env.keys"
  href: "/docs/custody/env-keys/"
- title: 1Password
  href: "/docs/custody/1password/"
- title: Bitwarden
  href: "/docs/custody/bitwarden/"
---

## <span id="native">Keyring</span>
{: #keyring}

By default, `dotenvx encrypt` stores a new private key in your OS keyring:

- macOS Keychain
- Windows Credential Manager
- Linux Secret Service

```console
$ dotenvx encrypt
◈ encrypted .env (039 D06) — private key stored in Keychain
```
{: copy="dotenvx encrypt"}

Commit the encrypted `.env` with your code. The private key stays on your machine, under your user account. Falls back to `.env.keys` when no keyring is available, such as in CI.

[Keyring Custody Guide →](/docs/custody/keyring/)

## Armor ⛨
{: #armor}

Encrypt, then run `dotenvx armor up` to keep your and your team’s private keys off device.

```console
$ dotenvx encrypt
$ dotenvx armor up
```
{: copy="dotenvx encrypt
dotenvx armor up"}

When you run your app with Dotenvx, it requests key access from Armor.

[Armor Custody Guide →](/docs/custody/armor/)

---

## <span id="production"><span id="change-custody"><span id="more">More Custody Options</span></span></span>
{: #custodians}

Store keys in a `.env.keys` file or a password manager your organization already uses. Each guide explains where your private keys are stored and how to set it up.

- <span id="env-keys"></span><span id="local-development"></span><span id="local"></span><span id="classic"></span>[.env.keys](/docs/custody/env-keys/)
- <span id="password-managers"></span>[1Password](/docs/custody/1password/)
- [Bitwarden](/docs/custody/bitwarden/)

Each custodian has `up` and `down` commands to move an existing key in or out, such as `dotenvx keyring up` or `dotenvx 1password up`.
