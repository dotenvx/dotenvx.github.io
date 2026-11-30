require "liquid"
require "json"
require_relative "../_plugins/cli_command_tree"

include CliCommandTree

checks = 0
assert = ->(condition, message) { raise message unless condition; checks += 1 }
entry = ->(label) { { "label" => label, "href" => "/#{label.tr(' ', '-')}/" } }
# Children deliberately precede their parents to exercise order independence.
commands = [
  entry.call("armor settings token --unmask"),
  entry.call("get --format json"),
  entry.call("get --format"),
  entry.call("armor settings token"),
  entry.call("armor settings"),
  entry.call("get"),
  entry.call("armor"),
  entry.call("--help")
]
commands.first["section_href"] = "/armor/settings/token/#unmask"
original = JSON.generate(commands)
tree = cli_command_tree(commands, true)
get = tree.find { |node| node["label"] == "get" }
assert.call(get["children"].map { |node| node["label"] } == ["--format json", "--format"], "flag values must stay under the command")
armor = tree.find { |node| node["label"] == "armor" }
settings = armor["children"].find { |node| node["label"] == "settings" }
token = settings["children"].find { |node| node["label"] == "token" }
flag = token["children"].first
assert.call(flag["label"] == "--unmask", "named subcommands must nest recursively")
assert.call(flag["href"] == "/armor/settings/token/#unmask", "section bookmarks must be preserved")
assert.call(tree.last["label"] == "Global options" && tree.last["children"].first["label"] == "--help", "global flags need their own group")
assert.call(JSON.generate(commands) == original, "grouping must not mutate shared command data")
assert.call(cli_command_tree([], true).empty?, "empty lists must not create a global group")
walk = ->(nodes) { nodes.flat_map { |node| [node] + walk.call(node["children"]) } }
ordinary = walk.call(cli_command_tree(commands)).find { |node| node["command"] == commands.first["label"] }
assert.call(ordinary["href"] == commands.first["href"], "ordinary links must remain available")
data = JSON.parse(File.read(File.expand_path("../_data/advanced_cli.json", __dir__)))
rendered = walk.call(cli_command_tree(data, true)).select { |node| node["href"] }
assert.call(rendered.size == data.size, "grouping must retain every command entry")
assert.call(rendered.map { |node| [node["command"], node["href"]] }.sort == data.map { |item| [item["label"], item.fetch("section_href", item["href"])] }.sort, "grouping must preserve labels and destinations, including duplicate entries")
puts "#{checks} command tree checks passed"
