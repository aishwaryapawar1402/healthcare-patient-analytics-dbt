{{ config(
    materialized='table'
) }}

-- Creates a Date Dimension using admission and discharge dates.

WITH all_dates AS (

    SELECT DATE_OF_ADMISSION AS FULL_DATE
    FROM {{ ref('silver_healthcare') }}

    UNION

    SELECT DISCHARGE_DATE AS FULL_DATE
    FROM {{ ref('silver_healthcare') }}

),

date_data AS (

    SELECT DISTINCT
        FULL_DATE
    FROM all_dates
    WHERE FULL_DATE IS NOT NULL

)

SELECT

    TO_NUMBER(TO_CHAR(FULL_DATE, 'YYYYMMDD')) AS DATE_KEY,

    FULL_DATE,

    YEAR(FULL_DATE) AS YEAR,

    MONTH(FULL_DATE) AS MONTH,

    MONTHNAME(FULL_DATE) AS MONTH_NAME,

    QUARTER(FULL_DATE) AS QUARTER,

    DAY(FULL_DATE) AS DAY,

    DAYNAME(FULL_DATE) AS DAY_NAME

FROM date_data