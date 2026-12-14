---
og_image:
  template: logo
  logo: _includes/icons/docs/prisma.html
  alt: Prisma Postgres
title: "Prisma Postgres"
social_title: "Encrypt Prisma Postgres connection strings with dotenvx"
description: "Keep your Prisma Postgres connection string in an encrypted .env file and inject it at runtime with dotenvx."
icon: prisma
show_icon: true
permalink: /docs/prisma-postgres/
markdown_url: /docs/prisma-postgres.md
agent_prompt: Set up Dotenvx with Prisma Postgres for me.
---

## Prerequisites

To get the most out of this guide, you'll need:

- [Node.js](https://nodejs.org/) for `npx` and the example script

You don't need a Prisma account to start. The guide creates a temporary [Prisma Postgres](https://www.prisma.io/postgres) database that you can claim later.

## Install

Get the Dotenvx CLI.

```console
$ curl -sfS https://dotenvx.sh | sh
```
{: copy="curl -sfS https://dotenvx.sh | sh"}

## Create a database

Create a database and write its connection string to `.env`.

```console
$ npx create-db@latest --env .env
Wrote DATABASE_URL and CLAIM_URL to .env
```
{: copy="npx create-db@latest --env .env"}

Both values are in plaintext for now. `DATABASE_URL` is the connection string. `CLAIM_URL` is a link that lets whoever opens it claim the database for their Prisma account, so treat it as a secret too.

```dotenv
# .env
DATABASE_URL="postgres://USER:PASSWORD@db.prisma.io:5432/postgres?sslmode=require"
CLAIM_URL="https://create-db.prisma.io/claim?projectID=proj_..."
```
{: .design-codeblock--nowrap copy="false"}

If you already have a database, [copy its direct connection string](https://www.prisma.io/docs/postgres/database/connecting-to-your-database) from the Prisma Console and save it as `DATABASE_URL` in `.env`.

## Encrypt

Encrypt the file. The `--custody env-keys` flag stores the private key in `.env.keys`.

```console
$ dotenvx encrypt --custody env-keys
```
{: copy="dotenvx encrypt --custody env-keys"}

The connection string and the claim link are now ciphertext. Ciphertext below is abbreviated.

```dotenv
# ◈ encrypted with Dotenvx
DOTENV_PUBLIC_KEY="DOTENV-PUBLIC-KEY-3-SECP256K1-02de42...?custody=env-keys"

# .env
DATABASE_URL="DOTENV-CIPHERTEXT-3-SECP256K1-AES256GCM-02de42d5db-..."
CLAIM_URL="DOTENV-CIPHERTEXT-3-SECP256K1-AES256GCM-02de42d5db-..."
```
{: .design-codeblock--nowrap copy="false"}

## Run

Install the [Prisma Postgres serverless driver](https://www.prisma.io/docs/postgres/database/serverless-driver).

```console
$ npm install @prisma/ppg
```
{: copy="npm install @prisma/ppg"}

Create `index.mjs`.

```javascript
// index.mjs
import { prismaPostgres, defaultClientConfig } from '@prisma/ppg'

const ppg = prismaPostgres(defaultClientConfig(process.env.DATABASE_URL))
const [{ now }] = await ppg.sql`select now()`.collect()

console.log(`Hello Prisma Postgres at ${now}`)
```
{: copy="false"}

Run it. Dotenvx decrypts `DATABASE_URL` and passes it to the process.

```console
$ dotenvx run -- node index.mjs
⟐ injected env (3) from .env (02D E42) — private key stored in .env.keys
Hello Prisma Postgres at 2026-12-09 11:51:33.492148+00
```
{: copy="dotenvx run -- node index.mjs"}

Other clients that read `DATABASE_URL`, such as `pg`, run the same way.

## Keep the database

A database from `create-db` is temporary. The command prints the date on which it is deleted unless you claim it. Print the claim link and open it in your browser.

```console
$ dotenvx get CLAIM_URL
https://create-db.prisma.io/claim?projectID=proj_...
```
{: copy="dotenvx get CLAIM_URL"}

## Commit

Commit the encrypted file. Keep `.env.keys` out of git. The `-f` flag adds the encrypted file even if your project ignores .env files.

```console
$ echo ".env.keys" >> .gitignore
$ git add .gitignore
$ git add -f .env
$ git commit -m "encrypt prisma postgres env"
```
{: copy="echo \".env.keys\" >> .gitignore
git add .gitignore
git add -f .env
git commit -m \"encrypt prisma postgres env\""}

Store `.env.keys` somewhere safe like [1Password](/docs/1password/) or [Armor](/docs/custody/armor/).

## Production

Give production its own database and its own file. Copy the direct connection string of your production database from the Prisma Console and write it with `dotenvx set`, which encrypts the value before it reaches the file.

```console
$ dotenvx set DATABASE_URL "postgres://USER:PASSWORD@db.prisma.io:5432/postgres?sslmode=require" -f .env.production --custody env-keys
```
{: .design-codeblock--nowrap copy="dotenvx set DATABASE_URL \"postgres://USER:PASSWORD@db.prisma.io:5432/postgres?sslmode=require\" -f .env.production --custody env-keys"}

`.env.production` gets its own key pair, so the key for `.env` cannot decrypt production. Check the connection, then commit the file.

```console
$ dotenvx run -f .env.production -- node index.mjs
$ git add -f .env.production
$ git commit -m "encrypt prisma postgres production env"
```
{: copy="dotenvx run -f .env.production -- node index.mjs
git add -f .env.production
git commit -m \"encrypt prisma postgres production env\""}

## Deploy

Set `DOTENV_PRIVATE_KEY_PRODUCTION` on your host and start your app with `--strict`, to stop the boot if a key is missing:

```console
$ dotenvx run -f .env.production --strict -- node index.mjs
```
{: copy="dotenvx run -f .env.production --strict -- node index.mjs"}

See the [platform guides](/docs/guides/#platforms) for where each host keeps the private key.

## Refresh credentials

Run `dotenvx set` again after you generate a new connection string in the Prisma Console.

```console
$ dotenvx set DATABASE_URL "postgres://USER:NEW_PASSWORD@db.prisma.io:5432/postgres?sslmode=require" -f .env.production
```
{: .design-codeblock--nowrap copy="dotenvx set DATABASE_URL \"postgres://USER:NEW_PASSWORD@db.prisma.io:5432/postgres?sslmode=require\" -f .env.production"}

`dotenvx set` reuses the existing key in `.env.keys`, so your deployed private keys keep working.
