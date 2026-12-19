-- Standardizes blood type values into uppercase format.

{% macro standardize_blood_type(column_name) %}

    UPPER(TRIM({{ column_name }}))

{% endmacro %}