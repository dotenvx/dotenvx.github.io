---
main_layout: single
doc_type: custody
title: 1Password
description: Keep your private keys in 1Password.
permalink: "/docs/custody/1password/"
eyebrow: Custody
eyebrow_href: "/docs/custody/"
mark: 1Password
---

Keep the encrypted .env file with your code and store its private key in 1Password.

## Install

Start with [Dotenvx](/docs/install/), then add the 1Password feature.

```console
$ dotenvx install --add 1password
```
{: copy="dotenvx install --add 1password"}

Set up [1Password CLI](https://developer.1password.com/docs/cli/get-started/) (op version 2) and sign in with an account that can create items in your vault.

## Encrypt
{: #store}

From the project directory containing your .env file, start encryption. At the private key custody prompt, select **more**, then **1Password**.

```console
$ dotenvx encrypt
```
{: copy="dotenvx encrypt"}

Commit the encrypted .env file. If you already keep its private key in .env.keys, follow the [1Password migration guide](/docs/cli/1password-up/) instead.

## Run

Run your app with Dotenvx from the same project directory. Dotenvx uses the signed-in 1Password CLI to read the private key and decrypt the environment variables for your app.

```console
$ dotenvx run -- node index.js
```
{: copy="dotenvx run -- node index.js"}

Replace node index.js with your app’s start command.

## Move back

To return to file-based custody, follow the [1Password down reference](/docs/cli/1password-down/). Keep the resulting .env.keys file out of Git.
