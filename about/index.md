---
title: About
description: "Your app gets secrets. Your agents get the policy."
permalink: /about/
main_layout: two-columns
keep_description_period: true
---

> {{ page.description }}

<p><img class="main-image" src="{{ '/about.png' | relative_url }}" alt="Scott Motte working on a laptop at an office desk" width="768" height="307"></p>

Coding agents now read your repo, run your app, and ship your changes. They should be able to do that work without ever being handed your secrets. [Dotenv.toml](/docs/dotenv-toml/) writes the policy down next to your code: which variables are required, what type each one is, and which values stay redacted. Dotenvx enforces it, so an agent can read what your configuration needs without seeing the secret values. Your app still gets the secrets it needs to run.

We’re the company behind [dotenv](https://github.com/motdotla/dotenv) and [dotenvx](https://github.com/dotenvx/dotenvx), both started by [Scott Motte](https://github.com/motdotla) (pictured above).

It started with a problem every developer recognizes. An app needs credentials, but those credentials don’t belong in its source code. [Dotenv](https://github.com/motdotla/dotenv) gave them a home in a small, readable file. No dashboard to learn. Just a file and the code you were already writing.

That simplicity mattered. But the file still had to reach teammates, build servers, and production. Keeping it out of Git meant finding another way to share it.

So we built [dotenvx](https://github.com/dotenvx/dotenvx). Encryption lets .env travel with your code while its private key stays separate. The same file becomes something you can version, review, and share through Git. Agents are the next step on that path.

Through each step, the aim stays the same: keep secrets safe without making software harder to ship.

## By the numbers

- **dotenv** is downloaded more than [300 million times a week](https://www.npmjs.com/package/dotenv) on npm and has [20,000+ GitHub stars](https://github.com/motdotla/dotenv).
- **dotenvx** is downloaded more than [24 million times a week](https://www.npmjs.com/package/@dotenvx/dotenvx) on npm and has [5,900+ GitHub stars](https://github.com/dotenvx/dotenvx).
- Dotenvx shows up in code and docs at [Google](https://github.com/search?q=dotenvx+org%3Agoogle&type=code), [NASA](https://github.com/search?q=repo%3Anasa%2Fearthdata-search+dotenvx&type=code), [AWS](https://docs.amplify.aws/nextjs/deploy-and-host/amplify-hosting/secrets-and-vars/#local-environment-2), and [CrowdStrike](https://github.com/search?q=org%3ACrowdStrike+dotenvx&type=code).

npm figures are for the week of November 29, 2026 and include CI and repeat installs.
{: .main-meta}

## Dotenvx 3.0

[Dotenvx 3.0](/blog/2026/11/24/dotenvx-3-0-0-rc0-91x-faster.html) stores new private keys in your OS [keyring](/docs/custody/keyring/) by default (macOS Keychain, Windows Credential Manager, or Linux Secret Service) instead of a `.env.keys` file. It also adds experimental [post-quantum encryption](/docs/encryption-formats/#mlkem768) with ML-KEM-768.

## Get in touch

Questions about the tools or the company? Reach us at [support@dotenvx.com](mailto:support@dotenvx.com). For security review materials, visit our [Trust Center](/trust/).

DOTENVX LLC<br>
2450 Colorado Ave #100<br>
Santa Monica, CA 90404
