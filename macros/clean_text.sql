-- Cleans text values by trimming spaces and converting them into InitCap format.

{% macro clean_text(column_name) %}

    INITCAP(TRIM({{ column_name }}))

{% endmacro %}
