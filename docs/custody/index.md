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
- title: ".env.keys"
  href: "/docs/custody/env-keys/"
- title: Armor ⛨
  href: "/docs/custody/armor/"
- title: 1Password
  href: "/docs/custody/1password/"
- title: Bitwarden
  href: "/docs/custody/bitwarden/"
---

## <span id="native">Keyring</span>
{: #keyring}

By default, `dotenvx encrypt` stores a new private key in your OS keyring: macOS Keychain, Windows Credential Manager, or Linux Secret Service.

```console
$ dotenvx encrypt
◈ encrypted .env (039 D06) — private key stored in Keychain
```
{: copy="dotenvx encrypt"}

Commit the encrypted `.env` with your code. The private key stays on your machine, under your user account.

[Full Keyring custody guide →](/docs/custody/keyring/)

## <span id="local-development"><span id="local"><span id="classic">.env.keys</span></span></span>
{: #env-keys}

Pass `--custody env-keys` to store the private key in a `.env.keys` file instead. Dotenvx also falls back to `.env.keys` when no keyring is available, such as in CI.

```console
$ dotenvx encrypt --custody env-keys
◈ encrypted .env (039 D06) — private key stored in .env.keys
```
{: copy="dotenvx encrypt --custody env-keys"}

Keep `.env.keys` out of Git. Commit the encrypted `.env` with your code.

```gitignore
# .gitignore
.env.keys
!.env
```
{: .filename-comment copy=".env.keys
!.env"}

Share the `.env.keys` file with your team. It’s more secure than sharing secrets directly, but it still means passing around a private key. Use Armor to keep private keys off team devices and enforce access policies.

[Full .env.keys custody guide →](/docs/custody/env-keys/)

## Armor ⛨
{: #armor}

Pass `--custody armor` to keep your and your team’s private keys off device.

```console
$ dotenvx encrypt --custody armor
◈ encrypted .env (039 D06) — private key stored in Armor ⛨
```
{: copy="dotenvx encrypt --custody armor"}

Or move an existing key to Armor with dotenvx armor up.

```console
$ dotenvx armor up
```
{: copy="dotenvx armor up"}

When you run your app with Dotenvx, it requests key access from Armor.

[Full Armor custody guide →](/docs/custody/armor/)

---

## <span id="production"><span id="change-custody"><span id="more">More Custody Options</span></span></span>
{: #custodians}

Store keys in a password manager your organization already uses. Each guide explains where your private keys are stored and how to set it up.

- <span id="password-managers"></span>[1Password](/docs/custody/1password/)
- [Bitwarden](/docs/custody/bitwarden/)

Each custodian has `up` and `down` commands to move an existing key in or out, such as `dotenvx keyring up` or `dotenvx 1password up`.
