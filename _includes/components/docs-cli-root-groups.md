{% assign command_group_heading = include.heading | default: '##' %}
{{ command_group_heading }} Core commands

<ul class="advanced-cli-commands">
{% for command in site.data.advanced_cli %}
{% assign command_prefix = command.label | slice: 0, 2 %}
{% if command.label contains ' ' or command_prefix == '--' or site.data.optional_cli_commands contains command.label %}{% continue %}{% endif %}
<li><a href="{{ command.href | relative_url }}">{{ command.label | escape }}</a></li>
{% endfor %}
</ul>

{{ command_group_heading }} Add more commands

Add with [`dotenvx install --add <feature>`]({{ '/docs/cli/install/#add' | relative_url }}).

<ul class="advanced-cli-commands">
{% for label in site.data.optional_cli_commands %}
{% assign command = site.data.advanced_cli | where: 'label', label | first %}
<li><a href="{{ command.href | relative_url }}">{{ command.label | escape }}</a></li>
{% endfor %}
</ul>
