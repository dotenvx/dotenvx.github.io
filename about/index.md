---
title: About
description: "We built dotenv. Now we’re securing it."
permalink: /about/
main_layout: two-columns
keep_description_period: true
---

> {{ page.description }}

<p><img class="main-image" src="{{ '/about.png' | relative_url }}" alt="Scott Motte working on a laptop at an office desk" width="768" height="307"></p>

We’re the company behind [dotenv](https://github.com/motdotla/dotenv) and [dotenvx](https://github.com/dotenvx/dotenvx), both started by [Scott Motte](https://github.com/motdotla) (pictured above).

We started with a problem every developer recognizes. An app needs credentials, but those credentials don’t belong in its source code. [Dotenv](https://github.com/motdotla/dotenv) gave them a home in a small, readable file. No dashboard to learn. Just a file and the code you were already writing.

That simplicity mattered. But the file still had to reach teammates, build servers, and production. Keeping it out of Git meant finding another way to share it.

So we built [dotenvx](https://github.com/dotenvx/dotenvx). Encryption lets .env travel with your code while its private key stays separate. The same file becomes something you can version, review, and share through Git.

Now we’re working on the next question: how can an agent work on your app without being handed its secrets? [Dotenv.toml](/docs/dotenv-toml/) makes the security policy explicit so software can enforce it. Your app gets secrets. Your agents get the policy.

Through each step, the aim stays the same: keep secrets safe without making software harder to ship.

## Get in touch

Questions about the tools or the company? Reach us at [support@dotenvx.com](mailto:support@dotenvx.com). For security review materials, visit our [Trust Center](/trust/).

DOTENVX LLC<br>
2450 Colorado Ave #100<br>
Santa Monica, CA 90404
