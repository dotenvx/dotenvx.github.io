---
doc_type: cli
title: backup
description: Back up your private keys with end-to-end encryption.
permalink: "/docs/cli/backup/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
command: dotenvx backup
global_options: true
requires_v3: true
options:
- title: backup --hostname
  href: "/docs/cli/backup/#hostname"
related:
- title: Dotenvx Backup
  href: "/backup/"
- title: Keyring custody
  href: "/docs/custody/keyring/"
- title: login
  href: "/docs/cli/login/"
---

Keep an end-to-end encrypted copy of your private keys. Only you can decrypt it. Backup is in beta and costs $1/mo.

```console
$ dotenvx backup
```
{: copy="dotenvx backup"}

`dotenvx backup` is the one Backup command. Each run takes this machine from wherever it is to backed up:

| This machine | What `dotenvx backup` does |
| --- | --- |
| No Backup yet | Opens the checkout, waits for payment, then sets up and backs up. |
| Paid, not set up here | Logs in, asks for your Backup password, then backs up. |
| Paid, set up on another machine | Logs in, asks for your Backup password, and restores your private keys here. |
| Set up here | Backs up every private key. |

## First run

Run it in a terminal. It opens the checkout in your browser and waits.

```console
$ dotenvx backup
◌ already have Backup? press ctrl+c and run [dotenvx login] first
◌ opened checkout [https://backup.dotenvx.com/buy?checkout=...]
✛ Backup active (you@example.com)
◌ log in to set up Backup on this machine
◉ logged in
◌ choose a Backup password – only you know it, it can't be reset, and DO NOT FORGET IT
✛ locked your Backup (end-to-end encrypted)
✛ backed up 3 private keys (Backup)
```
{: copy="dotenvx backup"}

You pay first. There is no account to create before the checkout. Afterwards you log in with the email you paid with.

The checkout expires after 30 minutes. If it does, the command stops with `CHECKOUT_EXPIRED`. Run `dotenvx backup` again.

## Your Backup password

You choose a Backup password the first time. It never leaves your machine.

- Only you know it. Dotenvx cannot read it or reset it.
- If you forget it, your backup cannot be decrypted.
- It is stretched with Argon2id using 1 GiB of memory, so unlocking takes a few seconds by design.

## What gets backed up

Backup covers the private keys in:

- your OS keyring (macOS Keychain, Windows Credential Manager, Linux Secret Service)
- 1Password and Bitwarden, when your build includes them
- a `.env.keys` file in the folder you run the command from

Armor private keys belong to a team and stay out of Backup.

Once Backup is set up, `dotenvx encrypt` backs up each new private key right away. Run `dotenvx backup` any time to back up everything again.

```console
$ dotenvx backup
✛ backed up 4 private keys (Backup)
```
{: copy="dotenvx backup"}

With nothing to back up it prints `○ no private keys to back up`.

## Another machine

Run the same command on a new machine. It asks for your Backup password and restores your private keys to the OS keyring.

```console
$ dotenvx backup
◌ log in to set up Backup on this machine
◉ logged in
◌ restoring Backup to this machine
◌ enter your Backup password
✛ unlocked your Backup (end-to-end encrypted)
✛ restored 3 private keys (Keychain)
```
{: copy="dotenvx backup"}

Restoring needs a login from the last hour. If yours is older, the command logs you in again first.

## How it is encrypted

Backup makes two key pairs on your machine: one ML-KEM-768 and one secp256k1. Each private key you back up is wrapped twice, once with each backup public key.

- The two backup public keys stay in your OS keyring. They can only encrypt.
- The two backup private keys are encrypted with a key stretched from your Backup password, then stored with Dotenvx.
- Nothing on your laptop can decrypt your backup without your password.

Backup needs an OS keyring. Where there is none, such as most CI runners, it stops with `KEYRING_FAILED`.

## Without a terminal

In a script, CI job, or coding agent there is no terminal to open a browser or type a password. `dotenvx backup` adapts:

- It prints the checkout link instead of opening it: `◌ open [url] to get Backup — $1/mo`.
- It waits for payment, prints `✛ Backup active (email)`, then stops and exits `0`.
- It prints the next step: `⮕ next run [dotenvx login], then [dotenvx backup]`.

Logging in and choosing a password need a person. An agent should hand those two commands to its user.

If the machine needs a login and there is no terminal, the command exits `1` with `login required. Try running [dotenvx login].`

## --hostname
{: #hostname}

Use a different Backup host. This is for self-hosted and local development setups.

```console
$ dotenvx backup --hostname http://backup.localhost:3000
```
{: copy="dotenvx backup --hostname http://backup.localhost:3000"}

`DOTENVX_BACKUP_HOSTNAME` sets the same value. Without either, Backup follows the service this machine is logged in to with [`dotenvx login --hostname`](/docs/cli/login/#hostname), and otherwise uses `https://backup.dotenvx.com`.

## Errors

| Error | What happened | Fix |
| --- | --- | --- |
| `CHECKOUT_EXPIRED` | The checkout was not paid within 30 minutes. | Run `dotenvx backup` again. |
| `WRONG_PASSWORD` | That password did not unlock your Backup. | Run `dotenvx backup` again with the right password. |
| `PASSWORD_MISMATCH` | The two new passwords did not match. Nothing was set up. | Run `dotenvx backup` again. |
| `PASSWORD_REQUIRED` | No password was given. | Run `dotenvx backup` in a terminal. |
| `KEYRING_FAILED` | The OS keyring is unavailable or its Backup entries are not valid. | Run on a machine with an OS keyring. |
| `BACKUP_KEYS_MISMATCH` | This machine's Backup keyring entries belong to a different Backup account. | Follow the fix the error prints, then run `dotenvx backup`. |
| `ARMOR_UNREACHABLE` | The Dotenvx service could not be reached. | Check your network, then run `dotenvx backup` again. |

See all [error codes](/docs/errors/).
