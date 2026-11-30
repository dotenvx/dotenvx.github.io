# frozen_string_literal: true

module CliCommandTree
  def cli_command_tree(commands, section_links = false)
    nodes = commands.map do |command|
      {
        "label" => command.fetch("label"),
        "command" => command.fetch("label"),
        "href" => section_links ? command.fetch("section_href", command.fetch("href")) : command.fetch("href"),
        "children" => []
      }
    end
    # Only actual named commands can own children. Flags and argument examples
    # stay together under their command rather than creating artificial levels.
    parents = nodes.select { |node| node["command"].match?(/\A[a-z0-9][a-z0-9-]*(?: [a-z0-9][a-z0-9-]*)*\z/) }
    parents = parents.sort_by { |node| -node["command"].length }
    roots = []
    global_options = { "label" => "Global options", "children" => [] }

    nodes.each do |node|
      label = node["label"]
      parent = parents.find { |candidate| label.start_with?(candidate["command"] + " ") }
      if parent
        node["label"] = label.delete_prefix(parent["command"] + " ")
        parent["children"] << node
      elsif label.start_with?("--")
        global_options["children"] << node
      else
        roots << node
      end
    end
    roots << global_options unless global_options["children"].empty?
    roots
  end
end

Liquid::Template.register_filter(CliCommandTree)
