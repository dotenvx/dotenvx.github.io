---
title: Pricing
description: "Dotenvx is free. Armor Small ⛨ is $10/mo for up to 10 users. Armor Big ⛨ is $100/mo for unlimited users. Unlimited secrets, environments, projects, and machines on both."
permalink: /pricing/
main_layout: wide

---

Dotenvx is free and open source. [Armor ⛨]({{ '/armor/' | relative_url }}) comes in two sizes, Small and Big. No per-seat math, and nothing you store is ever counted.

<div class="main-pricing-plans" markdown="block">
<section aria-labelledby="plan-small" markdown="block">

## Armor Small ⛨
{: #plan-small}

**$10/month** · up to 10 users

For a founder, a cofounder, and the people you trust.

- Unlimited secrets
- Unlimited environments and projects
- Unlimited machines, CI, and agent tokens
- Every Armor feature

[Start a 14-day trial](https://armor.dotenvx.com/signup){: data-umami-event="Pricing Small Signup link"}

</section>
<section aria-labelledby="plan-big" markdown="block">

## Armor Big ⛨
{: #plan-big}

**$100/month** · unlimited users

For the whole company, at the same price at 11 people or 500.

- Unlimited secrets
- Unlimited environments and projects
- Unlimited machines, CI, and agent tokens
- Every Armor feature

[Start a 14-day trial](https://armor.dotenvx.com/signup){: data-umami-event="Pricing Big Signup link"}

</section>
</div>

---

## Unlimited

<table class="main-data-table">
  <tbody>
    <tr><th scope="row">Secrets</th><td>Unlimited, with no per-config cap</td></tr>
    <tr><th scope="row">Environments</th><td>Unlimited. <code>.env.production</code>, <code>.env.staging</code>, <code>.env.whatever</code></td></tr>
    <tr><th scope="row">Projects</th><td>Unlimited</td></tr>
    <tr><th scope="row">Keys</th><td>Unlimited armored keys</td></tr>
    <tr><th scope="row">Machines</th><td>Unlimited servers, CI runners, and agent tokens. Never billed as seats</td></tr>
  </tbody>
</table>

Why we can say unlimited: Armor never stores your secrets. They stay encrypted in your repo, next to your code. Armor holds only the private key that decrypts them, so there's nothing to count, and nothing to cap.

---

## Every feature, every plan

<table class="main-data-table v2-features">
  <tbody>
    <tr><th scope="row">Offboarding</th><td>Remove someone, and their access ends</td></tr>
    <tr><th scope="row">Grants</th><td>Decide who can use each key</td></tr>
    <tr><th scope="row">Guard</th><td>Require approval before a key is released</td></tr>
    <tr><th scope="row">Sync</th><td>Send keys to infra and CI, never a laptop</td></tr>
    <tr><th scope="row">Audit</th><td>Every key request logged, with digests. 90-day history</td></tr>
    <tr><th scope="row">SOC 2 Type II</th><td>Report and controls in the <a href="{{ '/trust/' | relative_url }}">Trust Center</a></td></tr>
  </tbody>
</table>

The only difference between the plans is team size.

---

## The math

<table class="main-data-table">
  <thead>
    <tr><th scope="col">Team</th><th scope="col">Armor ⛨</th><th scope="col">Per user</th><th scope="col">Per-seat at $21/user</th></tr>
  </thead>
  <tbody>
    <tr><td>3</td><td>$10/mo</td><td>$3.33</td><td>$63/mo</td></tr>
    <tr><td>10</td><td>$10/mo</td><td>$1.00</td><td>$210/mo</td></tr>
    <tr><td>25</td><td>$100/mo</td><td>$4.00</td><td>$525/mo</td></tr>
    <tr><td>100</td><td>$100/mo</td><td>$1.00</td><td>$2,100/mo</td></tr>
  </tbody>
</table>

Per-seat secrets managers bill every person, and often every machine. Armor bills the team.

---

## Questions

**What counts as a user?**  
A person who signs in to Armor. Servers, CI runners, and agent tokens are free and unlimited.

**What happens at 11 users?**  
You move to Armor Big ⛨ at $100/month, and the price stops there.

**Do I need Armor to use Dotenvx?**  
No. `dotenvx encrypt` and `dotenvx run` are free forever under the BSD-3 license. Armor is for when keys should stay off laptops, and access should end when someone leaves.

