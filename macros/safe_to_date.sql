-- Safely converts column values into DATE data type.

{% macro safe_to_date(column_name) %}

    TRY_TO_DATE({{ column_name }})

{% endmacro %}