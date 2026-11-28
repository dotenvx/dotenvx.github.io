{% assign sdk_base = include.base | default: '/docs/sdk/' -%}
{% for sdk in include.languages -%}
{% assign sdk_path = sdk.slug | prepend: sdk_base | append: '/' -%}
- [{{ sdk.label }}]({{ sdk_path | relative_url }})
{% endfor %}
