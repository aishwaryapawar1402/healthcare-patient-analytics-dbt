-- Cleans string values by trimming spaces and converting empty strings into NULL.

{% macro clean_string(column_name) %}

    NULLIF(TRIM({{ column_name }}), '')

{% endmacro %}
