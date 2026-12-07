---
doc_type: cli
title: Keyring
description: Manage private keys in your OS secret store.
permalink: "/docs/cli/keyring/"
redirect_from:
- "/docs/cli/native/"
- "/docs/cli/native"
- "/docs/ref/cli/native/"
- "/docs/ref/cli/native"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
options_title: Commands
options:
- title: keyring up
  href: "/docs/cli/keyring/up/"
- title: keyring down
  href: "/docs/cli/keyring/down/"
- title: keyring list
  href: "/docs/cli/keyring/list/"
- title: keyring show
  href: "/docs/cli/keyring/show/"
platforms:
- id: macos
  label: macOS
  format: cli
  code: "$ dotenvx keyring list"
  copy_text: dotenvx keyring list
- id: windows
  label: Windows
  format: cli
  code: "$ dotenvx keyring list"
  copy_text: dotenvx keyring list
- id: linux
  label: Linux
  format: cli
  code: "$ dotenvx keyring list"
  copy_text: dotenvx keyring list
command: dotenvx keyring
global_options: true
---

Keyring uses your operating system's secret store: macOS Keychain, Windows Credential Manager, or Linux Secret Service. It is the default custody for new private keys.

{% include components/design-choice-code.html
  items=page.platforms
  selected="macos"
  lines=1
  aria_label="Operating system"
%}

On Linux, `secret-tool` and an available Secret Service are required.

Keyring is included in the default install. The legacy `dotenvx native` spelling still works as an alias.
