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
$ dx armor up
```
{: copy="dx armor up"}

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
$ dx armor up
```
{: copy="dx armor up"}

### --file (-f)
{: #up-file}

Move the matching local private key into Armor for a particular env file. This example selects the production env file.

```console
$ dx armor up -f .env.production
```
{: copy="dx armor up -f .env.production"}

### --team
{: #up-team}

Name the Armor team for this operation. Replace example-team with the team that owns the project.

```console
$ dx armor up --team example-team
```
{: copy="dx armor up --team example-team"}

### --token
{: #up-token}

Supply an access token for this request. The example uses a dummy token. Treat a real token as a credential and keep it out of shell history and logs.

```console
$ dx armor up --token example-token
```
{: copy="dx armor up --token example-token"}

## armor down
{: #down}

Dearmor a private key.

```console
$ dx armor down
```
{: copy="dx armor down"}

Use a specific env file.

```console
$ dx armor down -f .env.production
```
{: copy="dx armor down -f .env.production"}

Use a token or team.

```console
$ dx armor down --token token --team team
```
{: copy="dx armor down --token token --team team"}

### --file (-f)
{: #down-file}

Move the matching armored key back to your OS keyring, or to .env.keys when no keyring is available, for a particular env file. This example selects the production env file.

```console
$ dx armor down -f .env.production
```
{: copy="dx armor down -f .env.production"}

### --team
{: #down-team}

Name the Armor team for this operation. Replace example-team with the team that owns the project.

```console
$ dx armor down --team example-team
```
{: copy="dx armor down --team example-team"}

### --token
{: #down-token}

Supply an access token for this request. The example uses a dummy token. Treat a real token as a credential and keep it out of shell history and logs.

```console
$ dx armor down --token example-token
```
{: copy="dx armor down --token example-token"}

## armor list
{: #list}

List stored project keys.

```console
$ dx armor list
```
{: copy="dx armor list"}

### --pretty-print
{: #list-pretty-print}

Format the JSON for inspection.

```console
$ dx armor list --pretty-print
```
{: copy="dx armor list --pretty-print"}

### --token
{: #list-token}

Use an access token for this request. The example token is a placeholder.

```console
$ dx armor list --token example-token
```
{: copy="dx armor list --token example-token"}

## armor show
{: #show}

Print a stored keypair.

```console
$ dx armor show "$DOTENV_PUBLIC_KEY"
```
{: copy="dx armor show \"$DOTENV_PUBLIC_KEY\""}

Replace DOTENV_PUBLIC_KEY with the public key of the stored keypair. The JSON output includes its private key.

### --pretty-print
{: #show-pretty-print}

Format the JSON for inspection. Replace example-public-key with the public key. The command returns a private key, so the example discards stdout.

```console
$ dx armor show example-public-key --pretty-print > /dev/null
```
{: copy="dx armor show example-public-key --pretty-print > /dev/null"}

### --token
{: #show-token}

Use an access token for this request. The example token is a placeholder. Replace example-public-key with the public key. The command returns a private key, so the example discards stdout.

```console
$ dx armor show example-public-key --token example-token > /dev/null
```
{: copy="dx armor show example-public-key --token example-token > /dev/null"}

### --team
{: #show-team}

Look up a keypair for a particular team. Replace example-public-key with the public key. The command returns a private key, so the example discards stdout.

```console
$ dx armor show example-public-key --team example-team > /dev/null
```
{: copy="dx armor show example-public-key --team example-team > /dev/null"}

## armor open
{: #open}

[Watch demo]({{ site.data.videos['cli-armor-open'].url }})

Open an armored key in your browser.

```console
$ dx armor open
```
{: copy="dx armor open"}

### --file (-f)
{: #open-file}

Open the matching armored key in your browser for a particular env file. This example selects the production env file.

```console
$ dx armor open -f .env.production
```
{: copy="dx armor open -f .env.production"}

## armor invite
{: #invite}

Invite a member to your Armor team.

```console
$ dx armor invite --email teammate@example.com
```
{: copy="dx armor invite --email teammate@example.com"}

### --email
{: #invite-email}

Supply the address of the teammate to invite. The example uses a reserved example domain.

```console
$ dx armor invite --email teammate@example.com
```
{: copy="dx armor invite --email teammate@example.com"}

### --team
{: #invite-team}

Choose which team to invite the teammate to.

```console
$ dx armor invite --email teammate@example.com --team example-team
```
{: copy="dx armor invite --email teammate@example.com --team example-team"}

### --token
{: #invite-token}

Supply a token for the invitation request. Replace the dummy token only in a trusted local session.

```console
$ dx armor invite --email teammate@example.com --token example-token
```
{: copy="dx armor invite --email teammate@example.com --token example-token"}

## armor login
{: #login}

Log in to Dotenvx Armor.

```console
$ dx armor login
```
{: copy="dx armor login"}

After authentication, dotenvx first attempts to store your access token in your operating system's native secret store: macOS Keychain, Windows Credential Manager, or Linux Secret Service.

If native secure storage is unavailable, dotenvx falls back to its [settings file](/docs/cli/armor/introduction/#settings). This follows a common CLI credential-storage pattern: prefer protected OS storage when available while remaining usable in headless or minimal environments.

### --hostname
{: #login-hostname}

Sign in to the Armor service at a specific URL. Replace the example address with your configured service.

```console
$ dx armor login --hostname https://armor.example.com
```
{: copy="dx armor login --hostname https://armor.example.com"}

## armor logout
{: #logout}

Log out of Dotenvx Armor.

```console
$ dx armor logout
```
{: copy="dx armor logout"}

### --hostname
{: #logout-hostname}

Sign out of the Armor service at a specific URL. Replace the example address with your configured service.

```console
$ dx armor logout --hostname https://armor.example.com
```
{: copy="dx armor logout --hostname https://armor.example.com"}

## armor status
{: #status}

Print Armor status.

```console
$ dx armor status
on
```
{: copy="dx armor status"}

The command prints `on` when you are logged in and Armor is enabled. Otherwise, it prints `off`.

### Check whether Armor is enabled
{: #status-check-whether-armor-is-enabled}

In a shell script, test for the documented on status before continuing.

```console
$ dx armor status | grep -qx on && echo 'Armor is enabled'
```
{: copy="dx armor status | grep -qx on && echo 'Armor is enabled'"}

## armor settings
{: #settings}

Inspect and manage local Armor settings. Choose a setting below.

### armor settings username
{: #settings-username}

Print your username.

```console
$ dx armor settings username
```
{: copy="dx armor settings username"}

#### Identify the account
{: #settings-username-identify-the-account}

Read the configured username before working with a team. To capture it for a script, assign the output to a shell variable.

```console
$ armor_user=$(dx armor settings username)
```
{: copy="armor_user=$(dx armor settings username)"}

### armor settings token
{: #settings-token}

Print your masked access token.

```console
$ dx armor settings token
```
{: copy="dx armor settings token"}

#### --unmask
{: #settings-token-unmask}

With --unmask the command writes the full access token to stdout. Redirecting stdout here keeps the token out of the terminal.

```console
$ dx armor settings token --unmask > /dev/null
```
{: copy="dx armor settings token --unmask > /dev/null"}

### armor settings device
{: #settings-device}

Print your masked device public key.

```console
$ dx armor settings device
```
{: copy="dx armor settings device"}

#### --unmask
{: #settings-device-unmask}

Print the complete device public key when you need to identify this device. Default output masks the key.

```console
$ dx armor settings device --unmask
```
{: copy="dx armor settings device --unmask"}

### armor settings hostname
{: #settings-hostname}

Print the Armor hostname.

```console
$ dx armor settings hostname
```
{: copy="dx armor settings hostname"}

#### Inspect the service address
{: #settings-hostname-inspect-the-service-address}

Read the configured hostname before choosing a service for login or logout.

```console
$ armor_host=$(dx armor settings hostname)
```
{: copy="armor_host=$(dx armor settings hostname)"}

### armor settings path
{: #settings-path}

Print the settings file path.

```console
$ dx armor settings path
```
{: copy="dx armor settings path"}

#### Locate the settings directory
{: #settings-path-locate-the-settings-directory}

Pass the reported settings file path to dirname to print its parent directory.

```console
$ dirname "$(dx armor settings path)"
```
{: copy="dirname \"$(dx armor settings path)\""}

### armor settings on
{: #settings-on}

Turn Armor on.

```console
$ dx armor settings on
```
{: copy="dx armor settings on"}

#### Check the resulting status
{: #settings-on-check-the-resulting-status}

Enable Armor, then read its status. An on status also requires a signed-in account.

```console
$ dx armor settings on
$ dx armor status
```
{: copy="dx armor settings on
dx armor status"}

### armor settings off
{: #settings-off}

Turn Armor off.

```console
$ dx armor settings off
```
{: copy="dx armor settings off"}

#### Check the resulting status
{: #settings-off-check-the-resulting-status}

Disable Armor, then read its status. An on status also requires a signed-in account.

```console
$ dx armor settings off
$ dx armor status
```
{: copy="dx armor settings off
dx armor status"}
