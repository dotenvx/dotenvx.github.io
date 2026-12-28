---
title: "Go"
social_title: "Encrypt a .env file in Go"
description: "Encrypt a .env file in Go with dotenvx, commit it safely, and inject its secrets at runtime."
icon: go
permalink: /docs/go/
redirect_from:
  - /docs/languages/go
  - /docs/languages/go/
  - /docs/secrets-in-go/
  - /docs/secrets-in-go
---

## Install

Get the Dotenvx CLI.

```console
$ curl -sfS https://dotenvx.sh | sh
```
{: copy="curl -sfS https://dotenvx.sh | sh"}

## Encrypt

Encrypt your .env file.

```console
$ dx encrypt
```
{: copy="dx encrypt"}

## Inject

Then inject your encrypted secrets at runtime with `dx run`.


```go
package main

import (
  "fmt"
  "os"
)

func main() {
  fmt.Printf("HELLO: %s\n", os.Getenv("HELLO"))
}
```

```console
$ dx run -- go run main.go
```
{: copy="dx run -- go run main.go"}
