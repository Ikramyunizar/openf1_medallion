{% macro iceberg_safe_columns(relation, exclude=[]) %}
  {%- if not execute -%}
    *
  {%- else -%}
    {%- set cols = adapter.get_columns_in_relation(relation) -%}
    {%- for col in cols if col.name not in exclude %}
      {%- set dt = col.data_type | lower -%}
      {%- set name = adapter.quote(col.name) -%}
      {%- if dt in ('tinyint', 'smallint') -%}
        cast({{ name }} as integer) as {{ name }}
      {%- elif dt.startswith('char') -%}
        cast({{ name }} as varchar) as {{ name }}
      {%- elif dt.startswith('timestamp') and 'with time zone' in dt -%}
        cast({{ name }} as timestamp(6) with time zone) as {{ name }}
      {%- elif dt.startswith('timestamp') -%}
        cast({{ name }} as timestamp(6)) as {{ name }}
      {%- else -%}
        {{ name }}
      {%- endif -%}
      {{- "," if not loop.last }}
    {% endfor -%}
  {%- endif -%}
{% endmacro %}