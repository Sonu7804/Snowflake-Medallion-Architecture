# Snowflake Medallion Architecture (ELT Pipeline)

## Project Overview
This project demonstrates a practical implementation of an **ELT (Extract, Load, Transform)** pipeline using **Snowflake**. The data pipeline follows the **Medallion Architecture** (Bronze, Silver, and Gold layers) to process employee data from its raw state to a Business Intelligence (BI) ready state.

## Architecture & Outputs

### 1. Bronze Layer (Raw Data)
Raw employee CSV data was ingested into the `EMPLOYEE_INFO` table in the `RAW_DATA` schema without any modifications.

*(See Bronze Layer output below)*

![Bronze Layer Output](bronze_output.png)

### 2. Silver Layer (Cleaned Data)
The raw data was transformed using `CREATE TABLE AS SELECT (CTAS)`. Transformations included:
- Converting names to UPPERCASE for standardization.
- Categorizing employees into High/Medium/Low salary brackets using `CASE WHEN`.
- Extracting the joining year from the date column.

*(See Silver Layer output below)*

![Silver Layer Output](silver_output.png)

### 3. Gold Layer (BI Ready Data)
The cleaned data was aggregated using `GROUP BY` to create a `salary_category_summary` table. This provides direct insights like total employees, average salary, and total salary payouts per category, ready for BI tools like Power BI or Tableau.

*(See Gold Layer output below)*

![Gold Layer Output](gold_output.png)

## Technologies Used
- **Database/Data Warehouse:** Snowflake
- **Language:** SQL
- **Concepts:** ELT, Medallion Architecture, Data Ingestion, Data Transformation, Data Aggregation.

## Files in this Repository
- `Snowflake_Medallion_Architecture.sql`: Contains the complete SQL script for creating the virtual warehouse, databases, schemas, and performing the ELT transformations.
- `employees.csv`: The raw dataset used for ingestion.
