-- Gold Layer: Creates a metadata-driven One Big Table (OBT) using Jinja configuration and dynamic column 
-- selection from the Silver layer.


{{ config(
    materialized='table'
) }}

-- Gold Layer: Metadata-Driven One Big Table (OBT)

{% set configs = [

    {
        "table": ref('silver_healthcare'),
        "alias": "healthcare",
        "columns": [
            "RECORD_ID",
            "NAME",
            "AGE",
            "GENDER",
            "BLOOD_TYPE",
            "MEDICAL_CONDITION",
            "DATE_OF_ADMISSION",
            "DOCTOR",
            "HOSPITAL",
            "INSURANCE_PROVIDER",
            "BILLING_AMOUNT",
            "BILLING_STATUS",
            "ROOM_NUMBER",
            "ADMISSION_TYPE",
            "DISCHARGE_DATE",
            "MEDICATION",
            "TEST_RESULTS"
        ]
    }

] %}

-- Step 1: Dynamically generate selected columns

SELECT

{% for config in configs %}

    {% for column in config['columns'] %}

        {{ config['alias'] }}.{{ column }}
        {% if not loop.last %},{% endif %}

    {% endfor %}

{% endfor %}

-- Step 2: Generate source table dynamically

FROM

{% for config in configs %}

    {% if loop.first %}

        {{ config['table'] }} AS {{ config['alias'] }}

    {% endif %}

{% endfor %}
