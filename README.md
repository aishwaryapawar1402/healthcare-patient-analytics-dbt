# Healthcare Patient Analytics – End-to-End Data Engineering Project

## Project Overview

This project implements an end-to-end healthcare data engineering pipeline using AWS, Snowflake, and dbt.

The objective is to migrate healthcare patient data from MySQL to Amazon S3 using AWS DMS, load it into Snowflake, and transform the data into analytics-ready datasets using dbt.

## Architecture

**Data_Flow**

```mermaid
flowchart TD
    A["Kaggle Healthcare Dataset"]
    B["AWS EC2 Ubuntu"]
    C["MySQL Server"]
    D["HealthcareDB"]
    E["AWS DMS - Full Load"]
    F["Amazon S3"]
    G["Snowflake Data Warehouse"]

    subgraph DBT["dbt Transformation - Medallion Architecture"]
        H["Bronze Layer"]
        I["Silver Layer"]
        J["Gold Layer"]
    end

    subgraph GOLD["Gold Data Models"]
        K["Fact Table"]
        L["Dimension Tables"]
        M["One Big Table - OBT"]
    end

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    G --> H
    H --> I
    I --> J
    J --> K
    J --> L
    J --> M
```

## Technologies Used

- **Database:** MySQL
- **Cloud Platform:** AWS
- **AWS Services:** EC2, DMS, Amazon S3
- **Data Warehouse:** Snowflake
- **Transformation:** dbt Core, SQL, Jinja
- **Version Control:** Git, GitHub

## Project Implementation

### 1. Data Source
- Downloaded the healthcare dataset from Kaggle.
- Dataset contains 55,500 patient records.
- Prepared the source table in MySQL.

### 2. MySQL on AWS EC2
- Configured a MySQL server on an AWS EC2 Ubuntu instance.
- Created the HealthcareDB database.
- Loaded the healthcare dataset into the source table.

### 3. AWS Database Migration Service (DMS)
- Configured MySQL as the source endpoint.
- Configured Amazon S3 as the target endpoint.
- Created and executed a full-load migration task.
- Successfully migrated the source data to Amazon S3.

### 4. Amazon S3
- Used Amazon S3 as the migration target and data storage layer.
- Verified the migrated healthcare data files.

### 5. Snowflake
- Used Snowflake as the cloud data warehouse.
- Prepared the healthcare raw data for dbt transformations.

### 6. dbt Transformations

Implemented the Medallion Architecture:

**Bronze Layer**
- Created the raw healthcare model.
- Preserved the source data structure.

**Silver Layer**
- Cleaned and standardized healthcare data.
- Handled NULL values and data type conversions.
- Standardized gender, blood type, dates, and text fields.
- Added billing status classification.
- Applied deduplication and data quality filters.

**Gold Layer**
- Created an analytics-ready One Big Table (OBT).
- Implemented a Star Schema.
- Created Fact and Dimension tables.

## Gold Layer Data Models

### Dimension Tables
- DIM_PATIENT
- DIM_DOCTOR
- DIM_HOSPITAL
- DIM_MEDICAL
- DIM_INSURANCE
- DIM_DATE

### Fact Table
- FACT_PATIENT_ADMISSIONS

### OBT Model
- GOLD_PATIENT_ANALYTICS_OBT

## Data Quality and Testing

- Implemented dbt data tests.
- Validated uniqueness and not-null constraints.
- Validated relationships between Fact and Dimension tables.
- Verified record counts and referential integrity.
- Successfully executed dbt build.

**Validation Result:** 30 dbt tests passed successfully.

## Project Highlights

- End-to-end data migration using AWS DMS.
- Cloud data storage using Amazon S3.
- Data warehousing using Snowflake.
- SQL-based transformations using dbt.
- Reusable Jinja macros.
- Medallion Architecture implementation.
- Star Schema and OBT data modeling.
- Git and GitHub version control.

## Repository Structure

```text
healthcare_patient_analytics/
│
├── analyses/
├── macros/
├── models/
│   ├── BRONZE/
│   ├── SILVER/
│   └── GOLD/
│       ├── DIMENSION/
│       └── FACT/
├── seeds/
├── snapshots/
├── tests/
├── dbt_project.yml
├── README.md
└── .gitignore
```

## Author

**Aishwarya Pawar**

Data Engineer | Snowflake Developer

GitHub: https://github.com/aishwaryapawar1402
