---
title: Install Dotenvx for Go
main_layout: single
description: Add the Dotenvx module to your Go project.
permalink: /docs/install/go/
---

Use Go 1.22 or later with cgo enabled and a C compiler. From your module directory, add the SDK.

```console
$ go get github.com/dotenvx/dotenvx-go
```
{: copy="go get github.com/dotenvx/dotenvx-go"}

The module includes native builds for macOS and glibc Linux on amd64 and arm64.

See the [Go SDK guide](/docs/sdk/go/) for usage and API details.
