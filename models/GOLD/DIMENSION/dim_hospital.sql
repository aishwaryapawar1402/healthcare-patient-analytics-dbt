
{{ config(
    materialized='table'
) }}

-- Creates a unique Hospital Dimension with a generated surrogate key.

WITH hospital_data AS (

    SELECT DISTINCT
        HOSPITAL

    FROM {{ ref('silver_healthcare') }}

)

SELECT

    MD5(
        COALESCE(HOSPITAL, '')
    ) AS HOSPITAL_KEY,

    HOSPITAL

FROM hospital_data