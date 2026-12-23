World Layoffs Data Cleaning Project

 Project Overview

This project focuses on cleaning and preparing a World Layoffs dataset using MySQL.

The main objective is to improve data quality by identifying duplicate records, standardizing inconsistent data, handling missing values, and preparing the dataset for further analysis.

 Tools Used

- MySQL
- MySQL Workbench


 Dataset

The project uses a World Layoffs dataset containing information about companies, industries, locations, dates, and employee layoffs.

 Data Cleaning Process

 1. Creating Staging Tables
- Created staging tables to preserve the original dataset.
- Copied the raw data into a working table.

 2. Removing Duplicates
- Used `ROW_NUMBER()` to identify duplicate records.
- Applied Common Table Expressions (CTEs).
- Removed duplicate records while retaining one occurrence.

3. Standardizing Data
- Used `TRIM()` to remove unnecessary spaces.
- Standardized industry names.
- Cleaned country names.
- Converted date values into the DATE data type using `STR_TO_DATE()`.

 4. Handling Missing Values
- Identified NULL and blank values.
- Used self-joins to populate missing industry values where possible.
- Removed records where both total layoffs and percentage layoffs were missing.

5. Data Validation
- Checked for remaining duplicates.
- Inspected missing values.
- Reviewed the final cleaned dataset.

 SQL Concepts Demonstrated

- SELECT, INSERT, UPDATE and DELETE
- CREATE TABLE and ALTER TABLE
- Common Table Expressions (CTEs)
- Window Functions
- ROW_NUMBER()
- JOINs
- GROUP BY and HAVING
- Data type conversion

 Project Objective

To develop practical SQL data-cleaning skills and prepare a reliable dataset for exploratory data analysis (EDA).

 Author

GitHub: [Gigi-9](https://github.com/Gigi-9)
