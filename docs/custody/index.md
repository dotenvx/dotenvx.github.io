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
- title: Classic (.env.keys)
  href: "/docs/custody/classic/"
- title: Armor ⛨
  href: "/docs/custody/armor/"
- title: Native
  href: "/docs/custody/native/"
- title: 1Password
  href: "/docs/custody/1password/"
- title: Bitwarden
  href: "/docs/custody/bitwarden/"
---

## <span id="local-development"><span id="local">Classic (.env.keys)</span></span>
{: #classic}

When you run dotenvx encrypt and choose Classic, Dotenvx stores your private key in `.env.keys`.

```console
$ dotenvx encrypt
? Choose private key custody
❯ ⛉ Classic (.env.keys)
```
{: .custody-prompt copy="dotenvx encrypt"}

Keep `.env.keys` out of Git. Commit the encrypted `.env` with your code.

```gitignore
# .gitignore
.env.keys
!.env
```
{: .filename-comment copy=".env.keys
!.env"}

Share the `.env.keys` file with your team. It’s more secure than sharing secrets directly, but it still means passing around a private key. Use Armor to keep private keys off team devices and enforce access policies.

That’s it! Your secrets are encrypted, with the private key stored in `.env.keys`.

[Full Classic custody guide →](/docs/custody/classic/)

## Armor ⛨
{: #armor}

Choose Armor to keep your and your team’s private keys off device.

```console
$ dotenvx encrypt
? Choose private key custody
❯ ⛨ Armor (Off-device keys)
```
{: .custody-prompt copy="dotenvx encrypt"}

Or if you started with Classic, convert to an armored private key with the command dotenvx armor up.

```console
$ dotenvx armor up
◈ moved private key from .env.keys to Armor for .env (039 D06)
```
{: copy="dotenvx armor up"}

When you run your app with Dotenvx, it requests key access from Armor.

That’s it! Your secrets are encrypted, with Armor managing access to the private key.

[Full Armor custody guide →](/docs/custody/armor/)

---

## <span id="production"><span id="change-custody"><span id="more">More Custody Options</span></span></span>
{: #custodians}

Choose a different custodian that meets your organization’s security requirements. Each guide explains where your private keys are stored and how to set it up.

- [Native](/docs/custody/native/)
- <span id="password-managers"></span>[1Password](/docs/custody/1password/)
- [Bitwarden](/docs/custody/bitwarden/)
