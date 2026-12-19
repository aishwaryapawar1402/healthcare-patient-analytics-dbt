{{ config(
    materialized='table'
) }}

-- Creates the Patient Admissions Fact Table by joining all Dimension Tables.

SELECT

    s.RECORD_ID,

    p.PATIENT_KEY,

    d.DOCTOR_KEY,

    h.HOSPITAL_KEY,

    m.MEDICAL_KEY,

    i.INSURANCE_KEY,

    TO_NUMBER(TO_CHAR(s.DATE_OF_ADMISSION, 'YYYYMMDD'))
        AS ADMISSION_DATE_KEY,

    TO_NUMBER(TO_CHAR(s.DISCHARGE_DATE, 'YYYYMMDD'))
        AS DISCHARGE_DATE_KEY,

    s.AGE,

    s.ROOM_NUMBER,

    s.BILLING_AMOUNT,

    s.BILLING_STATUS

FROM {{ ref('silver_healthcare') }} AS s

LEFT JOIN {{ ref('dim_patient') }} AS p
    ON s.NAME = p.NAME
    AND s.AGE = p.AGE
    AND s.GENDER = p.GENDER
    AND s.BLOOD_TYPE = p.BLOOD_TYPE

LEFT JOIN {{ ref('dim_doctor') }} AS d
    ON s.DOCTOR = d.DOCTOR

LEFT JOIN {{ ref('dim_hospital') }} AS h
    ON s.HOSPITAL = h.HOSPITAL

LEFT JOIN {{ ref('dim_medical') }} AS m
    ON s.MEDICAL_CONDITION = m.MEDICAL_CONDITION
    AND s.MEDICATION = m.MEDICATION
    AND s.TEST_RESULTS = m.TEST_RESULTS

LEFT JOIN {{ ref('dim_insurance') }} AS i
    ON s.INSURANCE_PROVIDER = i.INSURANCE_PROVIDER