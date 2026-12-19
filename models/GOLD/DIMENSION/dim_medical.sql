{{ config(
    materialized='table'
) }}

-- Creates a Medical Dimension containing condition, medication and test result details.

WITH medical_data AS (

    SELECT DISTINCT
        MEDICAL_CONDITION,
        MEDICATION,
        TEST_RESULTS

    FROM {{ ref('silver_healthcare') }}

)

SELECT

    MD5(
        CONCAT_WS('|',
            COALESCE(MEDICAL_CONDITION, ''),
            COALESCE(MEDICATION, ''),
            COALESCE(TEST_RESULTS, '')
        )
    ) AS MEDICAL_KEY,

    MEDICAL_CONDITION,
    MEDICATION,
    TEST_RESULTS

FROM medical_data