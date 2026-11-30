---
title: Ruby
description: Load encrypted environment values with the Ruby SDK.
permalink: "/docs/sdk/ruby/"
icon: ruby
---

## Packages

<div class="design-list">
<ul class="design-list-items">
<li>
<a class="design-link" href="https://rubygems.org/gems/dotenvx" target="_blank" rel="noopener noreferrer">dotenvx</a>
<span class="design-list-meta">RubyGems</span>
</li>
<li>
<a class="design-link" href="https://rubygems.org/gems/dotenvx-rails" target="_blank" rel="noopener noreferrer">dotenvx-rails</a>
<span class="design-list-meta">Rails</span>
</li>
</ul>
</div>

## Install

Ruby:

```console
$ gem install dotenvx
```
{: copy="gem install dotenvx"}

Rails:

```ruby
# Gemfile
gem "dotenvx-rails"
```
{: copy="false"}

## Usage

```ruby
require "dotenvx"
Dotenvx.load
# or: require "dotenvx/load"
```
{: copy="false"}

See the [Ruby](/docs/ruby/), [Rails](/docs/rails/), or [Sinatra](/docs/sinatra/) quickstart for a full walkthrough.
## Reference

- [load](/docs/sdk/ruby/load/)
- [load!](/docs/sdk/ruby/load-bang/)
- [overwrite](/docs/sdk/ruby/overwrite/)
- [overwrite!](/docs/sdk/ruby/overwrite-bang/)
- [parse](/docs/sdk/ruby/parse/)
- [update](/docs/sdk/ruby/update/)
- [preload](/docs/sdk/ruby/preload/)
- [Rails](/docs/sdk/ruby/rails/)
- [overload](/docs/sdk/ruby/overwrite/)
- [overload!](/docs/sdk/ruby/overwrite-bang/)

Stored-key custody uses a compatible Dotenvx CLI with sdk and the required provider feature on PATH. Matching environment keys and local .env.keys do not require remote custody.

The following examples use the [dotenvx 5.1.9 gem](https://rubygems.org/gems/dotenvx/versions/5.1.9). In an empty directory, create the sample file once. Run each Ruby block in a fresh process from that directory.

```sh
printf 'DEMO_COLOR=blue\n' > demo.env
```

## Dotenvx.load

Load one or more files into ENV and return a hash of assignments made. Existing environment values win by default. This method also installs stdout redaction for secrets marked by policy.

```ruby
require "dotenvx"
changed = Dotenvx.load("demo.env")
puts changed.fetch("DEMO_COLOR")  # blue
```

## Dotenvx.parse

Read filenames and return a hash without modifying ENV. Use cwd to resolve a relative filename against a project directory.

```ruby
require "dotenvx"
values = Dotenvx.parse(["demo.env"], cwd: Dir.pwd, strict: true)
puts values.fetch("DEMO_COLOR")  # blue
puts ENV.key?("DEMO_COLOR")      # false in a fresh process
```

### Options for load and parse

Both methods accept any number of filenames, including nested arrays, and these Ruby keywords:

| Keyword | Default | Effect |
| --- | --- | --- |
| overwrite | false | Set true to give incoming values precedence over existing values. With load, :warn skips existing ENV keys with a warning during the update. |
| ignore | [] | Suppress diagnostic codes supplied as strings, such as ["MISSING_ENV_FILE"]. The value true ignores missing files. |
| strict | false | Raise Dotenvx::ParseError on strict diagnostics. Read the diagnostic identifier from the exception’s code attribute. With ignore: false, a strict missing file raises Errno::ENOENT. |
| convention | nil | Select a file-loading convention, such as "nextjs". |
| environment | nil | Supply the environment name for file selection under a convention. |
| key_files | nil | Supply a key-file path or an array of paths for decryption. Adjacent key-file discovery is enabled. |
| resolve_references | false | Enable resolution of supported secret references. |
| cwd | Dir.pwd | Set the working directory used to resolve file paths. |

## Dotenvx.load!

Load files in strict mode. A missing file raises Errno::ENOENT. The bang and overwrite convenience methods accept filenames only.

```ruby
require "dotenvx"
begin
  Dotenvx.load!("missing-demo.env")
rescue Errno::ENOENT
  puts "Missing demo file"
end
```

## Dotenvx.overwrite

Load files with overwrite enabled. An incoming value replaces an existing ENV value.

```ruby
require "dotenvx"
ENV["DEMO_COLOR"] = "green"
Dotenvx.overwrite("demo.env")
puts ENV.fetch("DEMO_COLOR")  # blue
```

## Dotenvx.overload

Alias for Dotenvx.overwrite, with the same arguments and return value.

```ruby
require "dotenvx"
ENV["DEMO_COLOR"] = "green"
puts Dotenvx.overload("demo.env").fetch("DEMO_COLOR")  # blue
```

## Dotenvx.overwrite!

Combine overwrite with strict loading. A missing file raises Errno::ENOENT.

```ruby
require "dotenvx"
ENV["DEMO_COLOR"] = "green"
puts Dotenvx.overwrite!("demo.env").fetch("DEMO_COLOR")  # blue
```

## Dotenvx.overload!

Alias for Dotenvx.overwrite!, including strict error handling.

```ruby
require "dotenvx"
begin
  Dotenvx.overload!("missing-demo.env")
rescue Errno::ENOENT
  puts "Missing demo file"
end
```

## Dotenvx.update

Apply a hash directly to ENV and return the assignments made. Keys and values are converted to strings. With overwrite: false (default), existing keys are skipped. Use true to replace them or :warn to skip them with a warning.

```ruby
require "dotenvx"
ENV["DEMO_COLOR"] = "green"
changed = Dotenvx.update({ DEMO_COLOR: "blue", DEMO_PORT: 3000 }, overwrite: :warn)
puts ENV.fetch("DEMO_COLOR")      # green
puts changed.fetch("DEMO_PORT")   # 3000
```

## Dotenvx.instrumenter and Dotenvx.instrumenter=

These accessors read and write a module attribute. The 5.1.9 loading implementation does not call it.

```ruby
require "dotenvx"
marker = Object.new
Dotenvx.instrumenter = marker
puts Dotenvx.instrumenter.equal?(marker)  # true
```

## Preload at startup

With a .env file in the current directory, require dotenvx/load to call Dotenvx.load automatically. The separate dotenvx-rails gem loads the environment during Rails boot.

```sh
cp demo.env .env
ruby -rdotenvx/load -e 'puts ENV.fetch("DEMO_COLOR")'
```
