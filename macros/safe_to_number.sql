-- Safely converts column values into numeric data types.

{% macro safe_to_number(column_name) %}

    TRY_TO_NUMBER({{ column_name }})

{% endmacro %}