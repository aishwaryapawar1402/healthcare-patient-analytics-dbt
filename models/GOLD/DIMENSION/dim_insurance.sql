
{{ config(
    materialized='table'
) }}

-- Creates a unique Insurance Dimension with a generated surrogate key.

WITH insurance_data AS (

    SELECT DISTINCT
        INSURANCE_PROVIDER

    FROM {{ ref('silver_healthcare') }}

)

SELECT

    MD5(
        COALESCE(INSURANCE_PROVIDER, '')
    ) AS INSURANCE_KEY,

    INSURANCE_PROVIDER

FROM insurance_data