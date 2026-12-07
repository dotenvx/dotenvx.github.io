---
doc_type: cli
requires_v3: true
title: custom
main_title: "$ dotenvx custom"
description: Customize your Dotenvx build. Add or remove features.
permalink: "/docs/cli/custom/"
command: dotenvx custom
options:
- title: custom --add
  href: "/docs/cli/custom-add/"
- title: custom --remove
  href: "/docs/cli/custom-remove/"
- title: custom --version
  href: "/docs/cli/custom-version/"
- title: custom --directory
  href: "/docs/cli/custom-directory/"
- title: custom --os
  href: "/docs/cli/custom-os/"
- title: custom --arch
  href: "/docs/cli/custom-arch/"
- title: custom --id
  href: "/docs/cli/custom-id/"
- title: custom --hostname
  href: "/docs/cli/custom-hostname/"
global_options: true
---

Customize your Dotenvx build. Use [--add](/docs/cli/custom-add/) or [--remove](/docs/cli/custom-remove/) to change features while preserving your current version and other installed features.

Add 1Password:

```console
$ dotenvx custom --add 1password
```
{: copy="dotenvx custom --add 1password"}

Remove Armor:

```console
$ dotenvx custom --remove armor
```
{: copy="dotenvx custom --remove armor"}

Repeat --add or --remove, or pass comma-separated feature IDs, to change multiple features.

`dotenvx install` still works as an alias for `dotenvx custom`.

For a custom installation, choose a [version](/docs/cli/custom-version/) or [destination directory](/docs/cli/custom-directory/). See the options below for platform overrides and install requests.

## --add

Add a control to the current installation. To add several controls, repeat --add or pass comma-separated feature IDs.

```console
$ dotenvx custom --add 1password
```
{: copy="dotenvx custom --add 1password"}

## --remove

Remove a feature from the current installation. This example keeps the other features and the current version.

```console
$ dotenvx custom --remove telemetry
```
{: copy="dotenvx custom --remove telemetry"}

## Add and remove controls together

Use both flags in one request. This adds 1Password and removes telemetry from the resulting installation.

```console
$ dotenvx custom --add 1password --remove telemetry
```
{: copy="dotenvx custom --add 1password --remove telemetry"}

## --version

Pin the version to install. Here 3.0.0 is written to a separate directory.

```console
$ dotenvx custom --version 3.0.0 --directory ./bin
```
{: copy="dotenvx custom --version 3.0.0 --directory ./bin"}

## --directory

Choose where to write the executable. The default destination is alongside the running executable.

```console
$ dotenvx custom --directory ./bin
```
{: copy="dotenvx custom --directory ./bin"}

## --os

Choose the target operating system. When the target differs from your host, supply a separate destination directory.

```console
$ dotenvx custom --os linux --directory ./bin/linux
```
{: copy="dotenvx custom --os linux --directory ./bin/linux"}

## --arch

Choose the target architecture. Specify the operating system as well when preparing an installation for a particular machine.

```console
$ dotenvx custom --os darwin --arch arm64 --directory ./bin/darwin-arm64
```
{: copy="dotenvx custom --os darwin --arch arm64 --directory ./bin/darwin-arm64"}

## --id

Resume an existing install request. Replace ins_YOUR_REQUEST_ID with its ID. The request already specifies the features, version, and platform.

```console
$ dotenvx custom --id ins_YOUR_REQUEST_ID --directory ./bin
```
{: copy="dotenvx custom --id ins_YOUR_REQUEST_ID --directory ./bin"}

## --hostname

Point the installer at your install service. Replace the example URL with the address of your service.

```console
$ dotenvx custom --hostname https://armor.example.com --directory ./bin
```
{: copy="dotenvx custom --hostname https://armor.example.com --directory ./bin"}

## Global logging options

Use -v (--verbose), -d (--debug), or -l (--log-level) to control diagnostics. The available levels are error, warn, info, verbose, and debug. This example shows how to request verbose diagnostics for this install.

```console
$ dotenvx custom --log-level verbose --directory ./bin
```
{: copy="dotenvx custom --log-level verbose --directory ./bin"}
