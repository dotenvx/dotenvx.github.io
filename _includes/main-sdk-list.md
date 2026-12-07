{% assign sdk_base = include.base | default: '/docs/sdk/' -%}
{% for sdk in include.languages -%}
{% if include.registry and sdk.registry_url -%}
- [{{ sdk.label }}]({{ sdk.registry_url }})
{% else -%}
{% assign sdk_path = sdk.slug | prepend: sdk_base | append: '/' -%}
- [{{ sdk.label }}]({{ sdk_path | relative_url }})
{% endif -%}
{% endfor %}
