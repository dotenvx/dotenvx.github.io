---
doc_type: cli
title: Armor
description: Manage private keys and team access with Dotenvx Armor.
permalink: "/docs/cli/armor/introduction/"
redirect_from:
- "/docs/ref/cli/armor/"
- "/docs/ref/cli/armor"
- "/docs/advanced/armor"
- "/docs/advanced/armor/"
- "/docs/cli/armor"
- "/docs/cli/armor/"
- "/docs/cli/ops"
- "/docs/cli/ops/"
- "/docs/cli/ops/introduction"
- "/docs/cli/ops/introduction/"
- "/docs/ref/cli/armor/introduction"
- "/docs/ref/cli/armor/introduction/"
crumbs:
- label: Docs
  href: "/docs/introduction"
- label: CLI
  href: "/docs/cli"
- label: Armor
  href: "/docs/cli/armor/introduction/"
options_title: Commands
options:
- title: armor up
  href: "/docs/cli/armor/introduction/#up"
- title: armor down
  href: "/docs/cli/armor/introduction/#down"
- title: armor list
  href: "/docs/cli/armor/introduction/#list"
- title: armor show
  href: "/docs/cli/armor/introduction/#show"
- title: armor open
  href: "/docs/cli/armor/introduction/#open"
- title: armor invite
  href: "/docs/cli/armor/introduction/#invite"
- title: armor login
  href: "/docs/cli/armor/introduction/#login"
- title: armor logout
  href: "/docs/cli/armor/introduction/#logout"
- title: armor status
  href: "/docs/cli/armor/introduction/#status"
- title: armor settings
  href: "/docs/cli/armor/introduction/#settings"
command: dotenvx armor
global_options: true
---

Manage private keys and team access with Dotenvx Armor from your terminal. Every `armor` subcommand and flag is on this page.

```console
$ dotenvx armor up
```
{: copy="dotenvx armor up"}

| Command | What it does |
| --- | --- |
| [`armor up`](#up) | Armor a private key. |
| [`armor down`](#down) | Dearmor a private key. |
| [`armor list`](#list) | List stored project keys. |
| [`armor show`](#show) | Print a stored keypair. |
| [`armor open`](#open) | Open an armored key in the browser. |
| [`armor invite`](#invite) | Invite a member to your Armor team. |
| [`armor login`](#login) | Log in to Dotenvx Armor. |
| [`armor logout`](#logout) | Log out of Dotenvx Armor. |
| [`armor status`](#status) | Print Armor status. |
| [`armor settings`](#settings) | Manage Armor settings. |
| [`armor settings username`](#settings-username) | Print your username. |
| [`armor settings token`](#settings-token) | Print your access token, masked by default. |
| [`armor settings device`](#settings-device) | Print your device public key, masked by default. |
| [`armor settings hostname`](#settings-hostname) | Print the configured Armor hostname. |
| [`armor settings path`](#settings-path) | Print the settings file path. |
| [`armor settings on`](#settings-on) | Turn Armor on. |
| [`armor settings off`](#settings-off) | Turn Armor off. |

## armor up
{: #up}

[Watch demo]({{ site.data.videos['cli-armor-up'].url }})

Move a private key from `.env.keys` into Dotenvx Armor.

```console
$ dotenvx armor up
```
{: copy="dotenvx armor up"}

### --file (-f)
{: #up-file}

Move the matching local private key into Armor for a particular env file. This example selects the production env file.

```console
$ dotenvx armor up -f .env.production
```
{: copy="dotenvx armor up -f .env.production"}

### --team
{: #up-team}

Name the Armor team for this operation. Replace example-team with the team that owns the project.

```console
$ dotenvx armor up --team example-team
```
{: copy="dotenvx armor up --team example-team"}

### --token
{: #up-token}

Supply an access token for this request. The example uses a dummy token. Treat a real token as a credential and keep it out of shell history and logs.

```console
$ dotenvx armor up --token example-token
```
{: copy="dotenvx armor up --token example-token"}

## armor down
{: #down}

Dearmor a private key.

```console
$ dotenvx armor down
```
{: copy="dotenvx armor down"}

Use a specific env file.

```console
$ dotenvx armor down -f .env.production
```
{: copy="dotenvx armor down -f .env.production"}

Use a token or team.

```console
$ dotenvx armor down --token token --team team
```
{: copy="dotenvx armor down --token token --team team"}

### --file (-f)
{: #down-file}

Move the matching armored key back to your OS keyring, or to .env.keys when no keyring is available, for a particular env file. This example selects the production env file.

```console
$ dotenvx armor down -f .env.production
```
{: copy="dotenvx armor down -f .env.production"}

### --team
{: #down-team}

Name the Armor team for this operation. Replace example-team with the team that owns the project.

```console
$ dotenvx armor down --team example-team
```
{: copy="dotenvx armor down --team example-team"}

### --token
{: #down-token}

Supply an access token for this request. The example uses a dummy token. Treat a real token as a credential and keep it out of shell history and logs.

```console
$ dotenvx armor down --token example-token
```
{: copy="dotenvx armor down --token example-token"}

## armor list
{: #list}

List stored project keys.

```console
$ dotenvx armor list
```
{: copy="dotenvx armor list"}

### --pretty-print
{: #list-pretty-print}

Format the JSON for inspection.

```console
$ dotenvx armor list --pretty-print
```
{: copy="dotenvx armor list --pretty-print"}

### --token
{: #list-token}

Use an access token for this request. The example token is a placeholder.

```console
$ dotenvx armor list --token example-token
```
{: copy="dotenvx armor list --token example-token"}

## armor show
{: #show}

Print a stored keypair.

```console
$ dotenvx armor show "$DOTENV_PUBLIC_KEY"
```
{: copy="dotenvx armor show \"$DOTENV_PUBLIC_KEY\""}

Replace DOTENV_PUBLIC_KEY with the public key of the stored keypair. The JSON output includes its private key.

### --pretty-print
{: #show-pretty-print}

Format the JSON for inspection. Replace example-public-key with the public key. The command returns a private key, so the example discards stdout.

```console
$ dotenvx armor show example-public-key --pretty-print > /dev/null
```
{: copy="dotenvx armor show example-public-key --pretty-print > /dev/null"}

### --token
{: #show-token}

Use an access token for this request. The example token is a placeholder. Replace example-public-key with the public key. The command returns a private key, so the example discards stdout.

```console
$ dotenvx armor show example-public-key --token example-token > /dev/null
```
{: copy="dotenvx armor show example-public-key --token example-token > /dev/null"}

### --team
{: #show-team}

Look up a keypair for a particular team. Replace example-public-key with the public key. The command returns a private key, so the example discards stdout.

```console
$ dotenvx armor show example-public-key --team example-team > /dev/null
```
{: copy="dotenvx armor show example-public-key --team example-team > /dev/null"}

## armor open
{: #open}

[Watch demo]({{ site.data.videos['cli-armor-open'].url }})

Open an armored key in your browser.

```console
$ dotenvx armor open
```
{: copy="dotenvx armor open"}

### --file (-f)
{: #open-file}

Open the matching armored key in your browser for a particular env file. This example selects the production env file.

```console
$ dotenvx armor open -f .env.production
```
{: copy="dotenvx armor open -f .env.production"}

## armor invite
{: #invite}

Invite a member to your Armor team.

```console
$ dotenvx armor invite --email teammate@example.com
```
{: copy="dotenvx armor invite --email teammate@example.com"}

### --email
{: #invite-email}

Supply the address of the teammate to invite. The example uses a reserved example domain.

```console
$ dotenvx armor invite --email teammate@example.com
```
{: copy="dotenvx armor invite --email teammate@example.com"}

### --team
{: #invite-team}

Choose which team to invite the teammate to.

```console
$ dotenvx armor invite --email teammate@example.com --team example-team
```
{: copy="dotenvx armor invite --email teammate@example.com --team example-team"}

### --token
{: #invite-token}

Supply a token for the invitation request. Replace the dummy token only in a trusted local session.

```console
$ dotenvx armor invite --email teammate@example.com --token example-token
```
{: copy="dotenvx armor invite --email teammate@example.com --token example-token"}

## armor login
{: #login}

Log in to Dotenvx Armor.

```console
$ dotenvx armor login
```
{: copy="dotenvx armor login"}

After authentication, dotenvx first attempts to store your access token in your operating system's native secret store: macOS Keychain, Windows Credential Manager, or Linux Secret Service.

If native secure storage is unavailable, dotenvx falls back to its [settings file](/docs/cli/armor/introduction/#settings). This follows a common CLI credential-storage pattern: prefer protected OS storage when available while remaining usable in headless or minimal environments.

### --hostname
{: #login-hostname}

Sign in to the Armor service at a specific URL. Replace the example address with your configured service.

```console
$ dotenvx armor login --hostname https://armor.example.com
```
{: copy="dotenvx armor login --hostname https://armor.example.com"}

## armor logout
{: #logout}

Log out of Dotenvx Armor.

```console
$ dotenvx armor logout
```
{: copy="dotenvx armor logout"}

### --hostname
{: #logout-hostname}

Sign out of the Armor service at a specific URL. Replace the example address with your configured service.

```console
$ dotenvx armor logout --hostname https://armor.example.com
```
{: copy="dotenvx armor logout --hostname https://armor.example.com"}

## armor status
{: #status}

Print Armor status.

```console
$ dotenvx armor status
on
```
{: copy="dotenvx armor status"}

The command prints `on` when you are logged in and Armor is enabled. Otherwise, it prints `off`.

### Check whether Armor is enabled
{: #status-check-whether-armor-is-enabled}

In a shell script, test for the documented on status before continuing.

```console
$ dotenvx armor status | grep -qx on && echo 'Armor is enabled'
```
{: copy="dotenvx armor status | grep -qx on && echo 'Armor is enabled'"}

## armor settings
{: #settings}

Inspect and manage local Armor settings. Choose a setting below.

### armor settings username
{: #settings-username}

Print your username.

```console
$ dotenvx armor settings username
```
{: copy="dotenvx armor settings username"}

#### Identify the account
{: #settings-username-identify-the-account}

Read the configured username before working with a team. To capture it for a script, assign the output to a shell variable.

```console
$ armor_user=$(dotenvx armor settings username)
```
{: copy="armor_user=$(dotenvx armor settings username)"}

### armor settings token
{: #settings-token}

Print your masked access token.

```console
$ dotenvx armor settings token
```
{: copy="dotenvx armor settings token"}

#### --unmask
{: #settings-token-unmask}

With --unmask the command writes the full access token to stdout. Redirecting stdout here keeps the token out of the terminal.

```console
$ dotenvx armor settings token --unmask > /dev/null
```
{: copy="dotenvx armor settings token --unmask > /dev/null"}

### armor settings device
{: #settings-device}

Print your masked device public key.

```console
$ dotenvx armor settings device
```
{: copy="dotenvx armor settings device"}

#### --unmask
{: #settings-device-unmask}

Print the complete device public key when you need to identify this device. Default output masks the key.

```console
$ dotenvx armor settings device --unmask
```
{: copy="dotenvx armor settings device --unmask"}

### armor settings hostname
{: #settings-hostname}

Print the Armor hostname.

```console
$ dotenvx armor settings hostname
```
{: copy="dotenvx armor settings hostname"}

#### Inspect the service address
{: #settings-hostname-inspect-the-service-address}

Read the configured hostname before choosing a service for login or logout.

```console
$ armor_host=$(dotenvx armor settings hostname)
```
{: copy="armor_host=$(dotenvx armor settings hostname)"}

### armor settings path
{: #settings-path}

Print the settings file path.

```console
$ dotenvx armor settings path
```
{: copy="dotenvx armor settings path"}

#### Locate the settings directory
{: #settings-path-locate-the-settings-directory}

Pass the reported settings file path to dirname to print its parent directory.

```console
$ dirname "$(dotenvx armor settings path)"
```
{: copy="dirname \"$(dotenvx armor settings path)\""}

### armor settings on
{: #settings-on}

Turn Armor on.

```console
$ dotenvx armor settings on
```
{: copy="dotenvx armor settings on"}

#### Check the resulting status
{: #settings-on-check-the-resulting-status}

Enable Armor, then read its status. An on status also requires a signed-in account.

```console
$ dotenvx armor settings on
$ dotenvx armor status
```
{: copy="dotenvx armor settings on
dotenvx armor status"}

### armor settings off
{: #settings-off}

Turn Armor off.

```console
$ dotenvx armor settings off
```
{: copy="dotenvx armor settings off"}

#### Check the resulting status
{: #settings-off-check-the-resulting-status}

Disable Armor, then read its status. An on status also requires a signed-in account.

```console
$ dotenvx armor settings off
$ dotenvx armor status
```
{: copy="dotenvx armor settings off
dotenvx armor status"}
