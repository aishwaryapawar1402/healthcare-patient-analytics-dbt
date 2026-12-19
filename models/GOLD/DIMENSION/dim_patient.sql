
{{ config(
    materialized='table'
) }}

-- Creates Patient Dimension with unique patient attribute combinations.

WITH patient_data AS (

    -- Extract patient details from Silver layer

    SELECT DISTINCT
        NAME,
        AGE,
        GENDER,
        BLOOD_TYPE

    FROM {{ ref('silver_healthcare') }}

)

-- Generate a surrogate key and load patient details

SELECT
    MD5(
        CONCAT_WS('|',
            COALESCE(NAME, ''),
            COALESCE(TO_VARCHAR(AGE), ''),
            COALESCE(GENDER, ''),
            COALESCE(BLOOD_TYPE, '')
        )
    ) AS PATIENT_KEY,

    NAME,
    AGE,
    GENDER,
    BLOOD_TYPE

FROM patient_data
