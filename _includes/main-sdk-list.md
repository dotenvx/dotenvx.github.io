{% assign sdk_base = include.base | default: '/docs/sdk/' -%}
{% for sdk in include.languages -%}
{% assign slug = sdk.slug -%}
{% if include.base -%}{% assign slug = sdk.install_slug | default: sdk.slug -%}{% endif -%}
{% assign sdk_path = slug | prepend: sdk_base | append: '/' -%}
- [{{ sdk.label }}]({{ sdk_path | relative_url }})
{% endfor %}
