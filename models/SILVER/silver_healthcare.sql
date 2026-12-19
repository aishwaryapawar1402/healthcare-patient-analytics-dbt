
{{ config(
    materialized='table'
) }}

WITH source_data AS (

    -- Step 1: Extract data from Bronze layer

    SELECT *
    FROM {{ source('healthcare_source', 'HEALTHCARE_RAW') }}

),

cleaned_data AS (

    -- Step 2: Clean and transform data using macros

    SELECT
        {{ safe_to_number('RECORD_ID') }} AS RECORD_ID,

        {{ clean_string('NAME') }} AS NAME,

        {{ safe_to_number('AGE') }} AS AGE,

        {{ standardize_gender('GENDER') }} AS GENDER,

        {{ standardize_blood_type('BLOOD_TYPE') }} AS BLOOD_TYPE,

        {{ clean_text('MEDICAL_CONDITION') }} AS MEDICAL_CONDITION,

        {{ safe_to_date('DATE_OF_ADMISSION') }} AS DATE_OF_ADMISSION,

        {{ clean_string('DOCTOR') }} AS DOCTOR,

        {{ clean_string('HOSPITAL') }} AS HOSPITAL,

        {{ clean_string('INSURANCE_PROVIDER') }} AS INSURANCE_PROVIDER,

        TRY_TO_DECIMAL(BILLING_AMOUNT, 18, 2) AS BILLING_AMOUNT,

        CASE
            WHEN TRY_TO_DECIMAL(BILLING_AMOUNT, 18, 2) < 0
                THEN 'NEGATIVE_BILLING'
            ELSE 'VALID_BILLING'
        END AS BILLING_STATUS,

        {{ safe_to_number('ROOM_NUMBER') }} AS ROOM_NUMBER,

        INITCAP(TRIM(ADMISSION_TYPE)) AS ADMISSION_TYPE,

        {{ safe_to_date('DISCHARGE_DATE') }} AS DISCHARGE_DATE,

        {{ clean_text('MEDICATION') }} AS MEDICATION,

        {{ clean_text('TEST_RESULTS') }} AS TEST_RESULTS

    FROM source_data

),

validated_data AS (

    -- Step 3: Apply data quality validations

    SELECT *
    FROM cleaned_data
    WHERE
        RECORD_ID IS NOT NULL
        AND AGE BETWEEN 0 AND 120
        AND DATE_OF_ADMISSION IS NOT NULL

),

deduplicated_data AS (

    -- Step 4: Remove duplicate records using RECORD_ID

    SELECT *
    FROM validated_data

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY RECORD_ID
        ORDER BY RECORD_ID
    ) = 1

)

-- Step 5: Load cleaned data into Silver layer

SELECT *
FROM deduplicated_data
