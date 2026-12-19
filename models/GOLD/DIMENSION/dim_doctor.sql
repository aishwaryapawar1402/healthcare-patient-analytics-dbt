{{ config(
    materialized='table'
) }}

-- Creates a unique Doctor Dimension with a generated surrogate key.

WITH doctor_data AS (

    SELECT DISTINCT
        DOCTOR

    FROM {{ ref('silver_healthcare') }}

)

SELECT

    MD5(
        COALESCE(DOCTOR, '')
    ) AS DOCTOR_KEY,

    DOCTOR

FROM doctor_data