---
title: Pricing
description: "Dotenvx and Pulse ⎍ are free. Custom ⌬ is 10¢/build. Backup ✛ is $1/mo. Armor ⛨ is $10/mo for up to 9 people. Armor Heavy ⛨ is $100/mo for teams of 10+, with human approval and remote decryption. Prices in USD. Backup and Armor are billed monthly."
permalink: /pricing/
main_layout: single
---

> Heavy Metal Security–Lightweight Pricing

<style>
  .main .pricing-products :is(th, td):last-child { position: relative; padding-right: 30px; text-align: right; vertical-align: middle; white-space: nowrap; }
  .main .pricing-products :is(th, td):not(:first-child) { border-left: 0; }
  .main .pricing-products :is(th, td):not(:last-child) { border-right: 0; }
  .main .pricing-products .pricing-soc2 { width: 1%; padding-inline: 4px; vertical-align: middle; }
  .main .pricing-products .pricing-soc2 img { display: block; width: 22px; height: 22px; max-width: none; margin: 0; }
  /* The whole row is the link: the product's own link covers it, and the chevron says so. */
  .main .pricing-products tbody tr { position: relative; }
  .main .pricing-products tbody a { text-decoration: none; }
  .main .pricing-products tbody a::after { content: ""; position: absolute; inset: 0; z-index: 1; }
  .main .pricing-products tbody a:focus-visible { outline: none; }
  .main .pricing-products tbody a:focus-visible::after { outline: 2px solid var(--ink); outline-offset: -2px; }
  .main .pricing-products tbody tr:is(:hover, :focus-within) { background-color: light-dark(#e8e8ea, #242424); }
  .main .pricing-products tbody td:last-child::after { content: ""; position: absolute; top: 50%; right: 13px; width: 6px; height: 6px; border: solid var(--syntax); border-width: 1.5px 1.5px 0 0; transform: translateY(-50%) rotate(45deg); }
  .main .pricing-products tbody tr:hover td:last-child::after { border-color: var(--ink); }
</style>

<table class="main-data-table pricing-products">
  <thead>
    <tr><th scope="col" colspan="2">Product</th><th scope="col">Price</th></tr>
  </thead>
  <tbody>
    <tr><th scope="row" colspan="2"><a href="{{ '/docs/install/' | relative_url }}" data-umami-event="Pricing Products Dotenvx link">Dotenvx</a><br><span style="font-weight: 400;">For individuals, software teams, and enterprises</span></th><td>Free</td></tr>
    <tr><th scope="row" colspan="2"><a href="{{ '/pulse/' | relative_url }}" data-umami-event="Pricing Pulse link">Pulse&nbsp;⎍</a><br><span style="font-weight: 400;">For individuals</span></th><td>Free</td></tr>
    <tr><th scope="row" colspan="2"><a href="{{ '/custom/' | relative_url }}" data-umami-event="Pricing Custom link">Custom&nbsp;⌬</a><br><span style="font-weight: 400;">For custom workflows</span></th><td>10¢/build</td></tr>
    <tr><th scope="row"><a href="{{ '/backup/' | relative_url }}" data-umami-event="Pricing Backup link">Backup&nbsp;✛</a><br><span style="font-weight: 400;">For individuals</span></th><td class="pricing-soc2"><img src="{{ '/assets/img/aicpa-soc2.svg' | relative_url }}" alt="SOC 2 Type II" width="22" height="22"></td><td>$1/mo</td></tr>
    <tr><th scope="row"><a href="{{ '/armor/' | relative_url }}" data-umami-event="Pricing Armor link">Armor&nbsp;⛨</a><br><span style="font-weight: 400;">For teams of up to 9</span></th><td class="pricing-soc2"><img src="{{ '/assets/img/aicpa-soc2.svg' | relative_url }}" alt="SOC 2 Type II" width="22" height="22"></td><td>$10/mo</td></tr>
    <tr><th scope="row"><a href="{{ '/armor/' | relative_url }}" data-umami-event="Pricing Heavy link">Armor Heavy&nbsp;⛨</a><br><span style="font-weight: 400;">For teams of 10+. Adds human approval and remote decryption.</span></th><td class="pricing-soc2"><img src="{{ '/assets/img/aicpa-soc2.svg' | relative_url }}" alt="SOC 2 Type II" width="22" height="22"></td><td>$100/mo</td></tr>
  </tbody>
</table>

---

## Billing

**Trial**  
Armor is free for 14 days. You add a card to start, and it isn’t charged until the trial ends.

**Canceling**  
Cancel anytime from your billing settings.

**Annual plans**  
Prices are in USD, billed monthly. [Contact us](mailto:support@dotenvx.com) to pay yearly.
