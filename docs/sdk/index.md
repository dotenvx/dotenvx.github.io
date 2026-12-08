---
description: "Load encrypted environment values with the Dotenvx 3.0 SDKs. Browse language APIs and Rust primitives."
title: SDKs
permalink: /docs/sdk/
redirect_from:
  - /docs/ref/sdk
  - /docs/ref/sdk/
  - /docs/sdk/introduction
  - /docs/sdk/introduction/
sdk_languages:
  - label: Node.js
    slug: nodejs
    registry_url: "https://www.npmjs.com/package/@dotenvx/dotenvx"
  - label: Next.js
    slug: nextjs
    registry_url: "https://www.npmjs.com/package/@dotenvx/next-env"
    main_only: true
  - label: Python
    slug: python
    registry_url: "https://pypi.org/project/python-dotenvx/"
  - label: Ruby
    slug: ruby
    registry_url: "https://rubygems.org/gems/dotenvx"
  - label: Go
    slug: go
    registry_url: "https://pkg.go.dev/github.com/dotenvx/dotenvx/dotenvx-go"
    main_only: true
  - label: Rust
    slug: rust
    registry_url: "https://crates.io/crates/dotenvx-official"
  - label: PHP
    slug: php
    registry_url: "https://packagist.org/packages/dotenvx/phpdotenvx"
    main_only: true
---


> Load encrypted environment values from your language.

These references describe the Dotenvx 3.0 implementations. SDKs resolve and load configuration; use the [CLI](/docs/cli/) to edit env files.

## Languages

{% include main-sdk-list.md languages=page.sdk_languages %}

## API reference

{% for reference in site.data.advanced_sdk -%}
- [{{ reference.label }}]({{ reference.href }})
{% endfor %}
