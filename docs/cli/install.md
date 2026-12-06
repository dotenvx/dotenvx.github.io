---
doc_type: cli
requires_v3: true
title: install
main_title: "$ dotenvx install"
description: Add or remove features from your Dotenvx installation.
permalink: "/docs/cli/install/"
command: dotenvx install
options:
- title: install --add
  href: "/docs/cli/install-add/"
- title: install --remove
  href: "/docs/cli/install-remove/"
- title: install --build
  href: "/docs/cli/install-build/"
- title: install --version
  href: "/docs/cli/install-version/"
- title: install --directory
  href: "/docs/cli/install-directory/"
- title: install --os
  href: "/docs/cli/install-os/"
- title: install --arch
  href: "/docs/cli/install-arch/"
- title: install --id
  href: "/docs/cli/install-id/"
- title: install --hostname
  href: "/docs/cli/install-hostname/"
global_options: true
---

Use [--add](/docs/cli/install-add/) or [--remove](/docs/cli/install-remove/) to change features while preserving your current version and other installed features.

Add 1Password:

```console
$ dotenvx install --add 1password
```
{: copy="dotenvx install --add 1password"}

Remove Armor:

```console
$ dotenvx install --remove armor
```
{: copy="dotenvx install --remove armor"}

Repeat --add or --remove, or pass comma-separated feature IDs, to change multiple features.

For a custom installation, choose a [build](/docs/cli/install-build/), [version](/docs/cli/install-version/), or [destination directory](/docs/cli/install-directory/). See the options below for platform overrides and install requests.

## --add

Add a control to the current build. To add several controls, repeat --add or pass comma-separated feature IDs.

```console
$ dotenvx install --add protect
```
{: copy="dotenvx install --add protect"}

## --remove

Remove a feature from the current build. This example keeps the other features and the current version.

```console
$ dotenvx install --remove telemetry
```
{: copy="dotenvx install --remove telemetry"}

## Add and remove controls together

Use both flags in one request. This adds commit protection and removes telemetry from the resulting build.

```console
$ dotenvx install --add protect --remove telemetry
```
{: copy="dotenvx install --add protect --remove telemetry"}

## --build

Select a complete build directly, without opening a browser. Use default, armor, or a hyphen-separated list of feature IDs.

```console
$ dotenvx install --build armor
```
{: copy="dotenvx install --build armor"}

## --version

Pin the version to install. Here the default build of RC2 is written to a separate directory.

```console
$ dotenvx install --build default --version 3.0.0-rc2 --directory ./bin
```
{: copy="dotenvx install --build default --version 3.0.0-rc2 --directory ./bin"}

## --directory

Choose where to write the executable. The default destination is alongside the running executable.

```console
$ dotenvx install --build default --directory ./bin
```
{: copy="dotenvx install --build default --directory ./bin"}

## --os

Choose the target operating system. When the target differs from your host, supply a separate destination directory.

```console
$ dotenvx install --build default --os linux --directory ./build/linux
```
{: copy="dotenvx install --build default --os linux --directory ./build/linux"}

## --arch

Choose the target architecture. Specify the operating system as well when preparing a build for a particular machine.

```console
$ dotenvx install --build default --os darwin --arch arm64 --directory ./build/darwin-arm64
```
{: copy="dotenvx install --build default --os darwin --arch arm64 --directory ./build/darwin-arm64"}

## --id

Resume an existing install request. Replace ins_YOUR_REQUEST_ID with its ID. The request already specifies the build, version, and platform.

```console
$ dotenvx install --id ins_YOUR_REQUEST_ID --directory ./bin
```
{: copy="dotenvx install --id ins_YOUR_REQUEST_ID --directory ./bin"}

## --hostname

Point the installer at your install service. Replace the example URL with the address of your service.

```console
$ dotenvx install --hostname https://armor.example.com --build default --directory ./bin
```
{: copy="dotenvx install --hostname https://armor.example.com --build default --directory ./bin"}

## Global logging options

Use -v (--verbose), -d (--debug), or -l (--log-level) to control diagnostics. The available levels are error, warn, info, verbose, and debug. This example shows how to request verbose diagnostics for a default build.

```console
$ dotenvx install --log-level verbose --build default --directory ./bin
```
{: copy="dotenvx install --log-level verbose --build default --directory ./bin"}
