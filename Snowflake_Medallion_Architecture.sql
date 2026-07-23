/* ============================================================================
   SNOWFLAKE MEDALLION ARCHITECTURE (ELT PIPELINE)
   ============================================================================
   This script demonstrates the Extract, Load, Transform (ELT) process 
   using the Bronze, Silver, and Gold layer architecture.
   ============================================================================ */


/* ============================================================================
   PART 1: BRONZE LAYER (RAW DATA)
   Purpose: Ingesting raw, unprocessed data directly from the source.
   ============================================================================ */

-- 1. Create a Virtual Warehouse (Compute Engine)
CREATE WAREHOUSE IF NOT EXISTS HR_WH
WITH WAREHOUSE_SIZE = 'XSMALL' 
AUTO_SUSPEND = 300 
AUTO_RESUME = TRUE;

-- 2. Create the main Database
CREATE DATABASE IF NOT EXISTS HR_DB;
USE DATABASE HR_DB;

-- 3. Create the Schema for the Bronze Layer (Raw Data)
CREATE SCHEMA IF NOT EXISTS RAW_DATA;
USE SCHEMA RAW_DATA;

-- 4. Create an empty table to load the raw employee data (via UI or Stage)
CREATE TABLE employee_info (
    emp_id INT,
    first_name STRING,
    last_name STRING,
    salary INT,
    joining_date DATE
);

-- 5. Verify the raw data after loading
SELECT * FROM HR_DB.RAW_DATA.EMPLOYEE_INFO;


/* ============================================================================
   PART 2: SILVER LAYER (CLEANED & TRANSFORMED DATA)
   Purpose: Cleaning data, standardizing formats, and adding useful features.
   ============================================================================ */

-- 1. Create the Schema for the Silver Layer
CREATE SCHEMA IF NOT EXISTS SILVER_LAYER;
USE SCHEMA SILVER_LAYER;

-- 2. Transform the raw data and create a new clean table (CTAS)
CREATE TABLE employee_transformed AS
SELECT 
    emp_id,
    UPPER(first_name) AS first_name,      -- Transformation 1: Convert name to uppercase
    UPPER(last_name) AS last_name,
    salary,
    -- Transformation 2: Create a new category column based on salary
    CASE 
        WHEN salary >= 80000 THEN 'High Salary'
        WHEN salary >= 60000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category,
    -- Transformation 3: Extract only the year from the joining date
    EXTRACT(YEAR FROM joining_date) AS joining_year
FROM HR_DB.RAW_DATA.EMPLOYEE_INFO;

-- 3. Verify the cleaned and transformed data
SELECT * FROM HR_DB.SILVER_LAYER.employee_transformed;


/* ============================================================================
   PART 3: GOLD LAYER (BUSINESS INTELLIGENCE READY DATA)
   Purpose: Aggregated and summarized data ready for BI tools (Power BI/Tableau).
   ============================================================================ */

-- 1. Create the Schema for the Gold Layer
CREATE SCHEMA IF NOT EXISTS GOLD_LAYER;
USE SCHEMA GOLD_LAYER;

-- 2. Create an aggregated report table for Business Intelligence tools
CREATE TABLE salary_category_summary AS
SELECT 
    salary_category,
    COUNT(emp_id) AS total_employees,          -- Count how many employees are in each category
    SUM(salary) AS total_salary_payout,        -- Calculate the total salary given to this category
    ROUND(AVG(salary), 0) AS average_salary    -- Calculate the average salary
FROM HR_DB.SILVER_LAYER.EMPLOYEE_TRANSFORMED
GROUP BY salary_category;

-- 3. Verify the final aggregated BI ready data
SELECT * FROM HR_DB.GOLD_LAYER.salary_category_summary;
