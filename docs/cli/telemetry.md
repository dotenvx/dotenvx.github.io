---
doc_type: cli
title: telemetry
description: Show or change the anonymous telemetry setting.
permalink: "/docs/cli/telemetry/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
command: dotenvx telemetry
global_options: true
requires_v3: true
---

Show whether anonymous telemetry is on.

```console
$ dotenvx telemetry
telemetry on
```
{: copy="dotenvx telemetry"}

## off

Turn telemetry off for this machine. The setting is saved in your Dotenvx config folder.

```console
$ dotenvx telemetry off
telemetry off (DOTENVX_NO_TELEMETRY=true in ~/.config/dotenvx/.env)
```
{: copy="dotenvx telemetry off"}

## on

Turn telemetry back on.

```console
$ dotenvx telemetry on
telemetry on
```
{: copy="dotenvx telemetry on"}

## Other ways to turn it off

Any one of these is enough.

| Where | Setting |
| --- | --- |
| Environment | `DO_NOT_TRACK=1` |
| Environment | `DOTENVX_NO_TELEMETRY=true` |
| One project | `telemetry = false` at the root of `Dotenv.toml` |

```toml
# Dotenv.toml
telemetry = false
```
