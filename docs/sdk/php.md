---
title: PHP
description: Load encrypted environment values with the PHP SDK.
permalink: "/docs/sdk/php/"
icon: php
---

{% assign sdk = site.data.install_sdks_v2 | where: 'name', 'PHP' | first %}
## Package

[dotenvx/phpdotenvx]({{ sdk.package_url }})

## Install

Use [PIE](https://php.github.io/pie/) for the native extension and Composer for the PHP package.

{% assign install_commands = sdk.command | newline_to_br | split: '<br />' %}
{% capture install_display %}{% for command in install_commands %}$ {{ command | strip }}
{% endfor %}{% endcapture %}
{% include components/design-codeblock.html value=install_display format='cli' copy_text=sdk.command %}

## Usage

Load the `.env` file alongside `index.php` before reading variables in your app.

```php
<?php

require __DIR__ . '/vendor/autoload.php';

Dotenvx\Dotenvx::createImmutable(__DIR__)->safeLoad();
```

See the [PHP quickstart](/docs/php/) for the full encryption workflow.
## Reference

- [createImmutable](/docs/sdk/php/create-immutable/)
- [createMutable](/docs/sdk/php/create-mutable/)
- [load](/docs/sdk/php/load/)
- [safeLoad](/docs/sdk/php/safe-load/)

Stored-key custody uses a compatible Dotenvx CLI with sdk and the required provider feature on PATH. Matching environment keys and local .env.keys do not require remote custody.

The [dotenvx/phpdotenvx 1.1.5 package](https://packagist.org/packages/dotenvx/phpdotenvx#v1.1.5) exposes four public methods on Dotenvx\\Dotenvx. Install both dependencies above in a disposable project and save each PHP example as a separate script beside vendor/. Use this sample file for the first three examples:

```sh
printf 'DEMO_COLOR=blue\nDEMO_PORT=3000\n' > demo.env
```

## createImmutable

Create a loader that preserves existing environment values. The optional paths argument accepts a string or an array and defaults to an empty array. The factory returns a loader; call load or safeLoad to read values.

```php
<?php
require __DIR__ . '/vendor/autoload.php';

putenv('DEMO_COLOR=green');
$loader = Dotenvx\Dotenvx::createImmutable(__DIR__ . '/demo.env');
$loader->load();
echo getenv('DEMO_COLOR'), PHP_EOL; // green
```

## createMutable

Create a loader that can replace existing values. It accepts the same paths argument. Here the file value replaces the process value.

```php
<?php
require __DIR__ . '/vendor/autoload.php';

putenv('DEMO_COLOR=green');
$loader = Dotenvx\Dotenvx::createMutable([__DIR__ . '/demo.env']);
$loader->load();
echo getenv('DEMO_COLOR'), PHP_EOL; // blue
```

## load

Read the selected files, inject values into the process environment, and update the matching entries in $_ENV and $_SERVER. The returned array contains the injected values. The loader applies output redaction for secrets marked by policy.

```php
<?php
require __DIR__ . '/vendor/autoload.php';

$loader = Dotenvx\Dotenvx::createMutable(__DIR__ . '/demo.env');
$injected = $loader->load(strict: true);
echo $injected['DEMO_PORT'], PHP_EOL; // 3000
```

| Parameter | Default | Meaning |
| --- | --- | --- |
| strict | false | Raise RuntimeException for strict diagnostics. Otherwise diagnostics can be written to stderr. |
| ignore | [] | Array of diagnostic codes to suppress, such as ['MISSING_ENV_FILE']. |
| convention | null | Select a file-loading convention. |
| environment | null | Supply the environment name for file selection under a convention. |
| keyFiles | null | Supply an array of paths to private-key files for decryption. Adjacent key-file discovery is enabled. |
| resolveReferences | false | Enable resolution of supported secret references. |

## safeLoad

Load with the MISSING_ENV_FILE diagnostic suppressed. This method takes no arguments and returns the same kind of array as load. Use it when a configuration file is optional.

```php
<?php
require __DIR__ . '/vendor/autoload.php';

$loader = Dotenvx\Dotenvx::createImmutable(__DIR__ . '/missing-demo.env');
var_dump($loader->safeLoad()); // array(0) { }
```
