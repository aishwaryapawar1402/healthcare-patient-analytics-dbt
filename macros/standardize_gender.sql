-- Standardizes gender values into Male and Female formats.

{% macro standardize_gender(column_name) %}

    CASE
        WHEN UPPER(TRIM({{ column_name }})) IN ('MALE', 'M')
            THEN 'Male'

        WHEN UPPER(TRIM({{ column_name }})) IN ('FEMALE', 'F')
            THEN 'Female'

        ELSE NULLIF(TRIM({{ column_name }}), '')
    END

{% endmacro %}
