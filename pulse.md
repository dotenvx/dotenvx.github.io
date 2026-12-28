---
title: "Pulse ⎍"
seo_title: "Pulse · What's new at Dotenvx"
description: "The latest from Dotenvx: releases, blog posts, and changelog entries from the last 7 and 30 days."
permalink: /pulse/
main_layout: single
---

> What's new at Dotenvx

{% if site.data.pulse.image %}
<p><img class="main-image" src="{{ '/assets/img/pulse.svg' | relative_url }}?v={{ site.time | date: '%s' }}" alt="A square wave of the last 30 days, taller on busier days" width="768" height="307"></p>
{% endif %}

{% for period in site.data.pulse.periods %}
## {{ period.title }}

{{ period.summary }}

{% for entry in period.entries %}- {{ entry.date | date: "%b %-d" }} · {{ entry.text }}
{% endfor %}
{% endfor %}
