{{ config(materialized='table') }}

SELECT
     *
FROM {{ source('healthcare_source', 'HEALTHCARE_RAW') }}
