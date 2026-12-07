---
title: Deploy with a private key
description: Put your production private key in your host’s environment variables.
permalink: /docs/deploy/
markdown_url: /docs/deploy.md
main_layout: single
code_highlighting: true
redirect_from:
  - /docs/astro/deploy-private-key
  - /docs/astro/deploy-private-key/
  - /docs/bun/deploy-private-key
  - /docs/bun/deploy-private-key/
  - /docs/docker-compose/deploy-private-key
  - /docs/docker-compose/deploy-private-key/
  - /docs/docker/deploy-private-key
  - /docs/docker/deploy-private-key/
  - /docs/express/deploy-private-key
  - /docs/express/deploy-private-key/
  - /docs/fastify/deploy-private-key
  - /docs/fastify/deploy-private-key/
  - /docs/hono/deploy-private-key
  - /docs/hono/deploy-private-key/
  - /docs/nestjs/deploy-private-key
  - /docs/nestjs/deploy-private-key/
  - /docs/nextjs/deploy-private-key
  - /docs/nextjs/deploy-private-key/
  - /docs/nodejs/deploy-private-key
  - /docs/nodejs/deploy-private-key/
  - /docs/nuxt/deploy-private-key
  - /docs/nuxt/deploy-private-key/
  - /docs/platforms/aws-lambda
  - /docs/platforms/aws-lambda/
  - /docs/platforms/digital-ocean
  - /docs/platforms/digital-ocean/
  - /docs/platforms/fly
  - /docs/platforms/fly/
  - /docs/platforms/heroku
  - /docs/platforms/heroku/
  - /docs/platforms/netlify
  - /docs/platforms/netlify/
  - /docs/platforms/railway
  - /docs/platforms/railway/
  - /docs/platforms/render
  - /docs/platforms/render/
  - /docs/react-router/deploy-private-key
  - /docs/react-router/deploy-private-key/
  - /docs/remix/deploy-private-key
  - /docs/remix/deploy-private-key/
  - /docs/sveltekit/deploy-private-key
  - /docs/sveltekit/deploy-private-key/
  - /docs/tanstack-start/deploy-private-key
  - /docs/tanstack-start/deploy-private-key/
---

> {{ page.description }}

This works on any host that lets you set environment variables: Vercel, Netlify, Render, Railway, Fly, DigitalOcean, Heroku, AWS Lambda, a Docker host, or your own server. Anyone who has the private key can decrypt your production secrets, so treat it like any other production credential.

## Encrypt for production

```dotenv
# .env.production
HELLO="production"
```
{: copy='HELLO="production"'}

```console
$ dotenvx encrypt -f .env.production
```
{: copy="dotenvx encrypt -f .env.production"}

Commit the encrypted `.env.production` with your code.

## Get the private key

```console
$ dotenvx keypair DOTENV_PRIVATE_KEY_PRODUCTION -f .env.production
DOTENV-PRIVATE-KEY-3-SECP256K1-<production-private-key>
```
{: copy="dotenvx keypair DOTENV_PRIVATE_KEY_PRODUCTION -f .env.production"}

## Set it on your host

In your host’s environment variable settings, set:

- `DOTENV_PRIVATE_KEY_PRODUCTION` to the value printed above
- `DOTENV_FILE` to `.env.production`

Then redeploy. Make sure the variables are available wherever the app runs, and in the build step too if your framework reads secrets at build time.

## Run

Start your app with Dotenvx, the same way you do locally:

```console
$ dotenvx run -- node index.js
⟐ injected env (2) from .env.production (03A 61D) — private key provided by environment
```
{: copy="dotenvx run -- node index.js"}

If you load Dotenvx from your code with an SDK, no command change is needed. With Docker, pass both variables to the container:

```console
$ docker run --env DOTENV_FILE=.env.production --env DOTENV_PRIVATE_KEY_PRODUCTION your-image
```
{: copy="docker run --env DOTENV_FILE=.env.production --env DOTENV_PRIVATE_KEY_PRODUCTION your-image"}

That’s it. Your encrypted file ships with your code, and the key lives only in your host.

Want the key off your machines entirely? Use [Armor](/docs/custody/armor/) instead.
