# Online Learning Enrollment Analytics Platform

## Project Overview

The **Online Learning Enrollment Analytics Platform** is a Data Engineering project developed using **Databricks, SQL and Lakeflow Spark Declarative Pipelines**.

The main objective of this project is to transform raw online course enrollment data into clean, reliable and business-ready analytical datasets using the **Medallion Architecture (Bronze, Silver and Gold)**.

The platform helps understand course enrollments, revenue, learner progress, course completion, category performance and enrollment channels.

## Business Problem

The raw enrollment dataset contains several data quality issues, such as:

- Extra spaces and inconsistent capitalization.
- Messy learner email addresses.
- Missing values in important columns.
- Duplicate enrollment records.
- Invalid progress values below 0% or above 100%.
- Negative or missing prices.

These issues can affect enrollment counts, revenue calculations and business reports.

This project solves these problems through a structured and repeatable data pipeline.

## Project Objectives

- Load raw CSV data into Databricks using a Unity Catalog Volume.
- Store original data in the Bronze layer.
- Clean and validate data in the Silver layer.
- Separate valid and rejected records.
- Create Gold summary tables for business analysis.
- Perform data quality checks and reconciliation.
- Build a dashboard using Databricks AI/BI or Power BI.

## Technology Stack

| Technology | Purpose |
|---|---|
| Databricks | Data engineering platform |
| SQL | Data cleaning and transformation |
| Lakeflow Spark Declarative Pipelines | Pipeline development and execution |
| Unity Catalog | Data and file organization |
| Medallion Architecture | Bronze, Silver and Gold data layers |
| Databricks AI/BI / Power BI | Data visualization |

## Dataset Overview

- Dataset: `course_enrollments_raw.csv`
- Dataset type: Synthetic online learning enrollment data
- Total raw records: 1,283
- Total columns: 20
- Data coverage: 2025

The dataset contains learner details, course information, enrollment dates, payment details, progress percentages, hours watched and course ratings.

## Project Architecture

The project follows the Medallion Architecture.

### 1. Bronze Layer – Raw Data

- Ingested the source CSV file into Databricks.
- Created the Bronze streaming table.
- Preserved the original source values.
- Added source file name and ingestion timestamp.

**Table:** `bronze_course_enrollments`

### 2. Silver Layer – Data Cleaning

Performed data cleaning and validation using SQL.

Cleaning operations include:

- Removed duplicate enrollment records.
- Used `TRIM()` to remove extra spaces.
- Used `INITCAP()` to standardize category and course-level names.
- Used `LOWER()` to standardize email addresses.
- Used `COALESCE()` to handle selected missing values.
- Created a `learner_status` column using `CASE WHEN`.
- Applied data quality expectations to identify invalid progress and negative prices.
- Separated rejected records with rejection reasons.

**Tables:**
- `silver_enrollments_clean`
- `silver_enrollments_rejected`

### 3. Gold Layer – Business Analytics

Created business-ready summary tables using SQL aggregations and GROUP BY operations.

**Gold Tables:**

1. `gold_monthly_enrollments` – Monthly enrollments, unique learners, revenue, completions and hours watched.
2. `gold_category_summary` – Category-wise enrollments, revenue and completion performance.
3. `gold_course_summary` – Course-level enrollments, revenue, ratings and completion rate.
4. `gold_channel_summary` – Enrollment channel performance and revenue.
5. `gold_data_quality` – Data quality counts and reconciliation results.

## Data Quality and Validation

Data quality checks help ensure that the processed records are reliable.

Key validation rules:

- Enrollment IDs should be unique.
- Progress percentage must be between 0 and 100.
- Price paid must not be negative.
- Emails should be in lowercase without extra spaces.
- Missing category and city values should be handled.
- Rejected records should be stored with a reason.

**Reconciliation formula:**

`Bronze Rows = Clean Rows + Rejected Rows + Duplicate Rows`

Reference dataset counts from the project design:

| Metric | Expected Count |
|---|---:|
| Bronze records | 1,283 |
| Clean records | 1,241 |
| Rejected records | 19 |
| Duplicate records removed | 23 |

## Dashboard

The project design includes a three-page dashboard using Databricks AI/BI or Power BI.

### Page 1: Overview
- Total enrollments
- Revenue
- Course completions
- Hours watched
- Monthly revenue trends
- Learner status distribution

### Page 2: Courses and Channels
- Top 10 courses by revenue
- Completion rate by category
- Enrollments by channel
- Revenue by channel
- Course ratings

### Page 3: Data Quality
- Bronze records
- Clean records
- Rejected records
- Duplicate records
- Learner counts before and after email cleaning
- Data quality problem counts
- Reconciliation status

## Project Workflow

1. Understand the source dataset and business requirements.
2. Create the Databricks catalog, schema and Volume.
3. Upload the CSV file.
4. Ingest raw data into the Bronze layer.
5. Clean and validate data in the Silver layer.
6. Create Gold business summary tables.
7. Perform data quality checks and reconciliation.
8. Build the dashboard.
9. Validate the final results.

## Key Learnings

Through this project, I gained practical knowledge of:

- Databricks workspace and Unity Catalog.
- SQL-based data ingestion and transformation.
- Lakeflow Spark Declarative Pipelines.
- Medallion Architecture.
- Data cleaning and data quality expectations.
- Materialized views and streaming tables.
- Business analytics and dashboard development.

## Repository Structure

```text
Online-Learning-Enrollment-Analytics/
│
├── README.md
│
├── data/
│   └── course_enrollments_raw.csv
│
├── sql/
│   ├── bronze_ingestion.sql
│   ├── silver_cleaning.sql
│   ├── silver_rejected.sql
│   ├── gold_tables.sql
│   └── data_quality.sql
│
├── screenshots/
│   ├── pipeline_graph.png
│   ├── bronze_table.png
│   ├── silver_tables.png
│   ├── gold_tables.png
│   └── dashboard.png
│
└── documentation/
    └── project_documentation.pdf
```

*Note: This is a suggested repository structure. Update the filenames and folders to match the files you actually upload.*

## Conclusion

This project demonstrates how raw online learning enrollment data can be transformed into clean and trusted analytical datasets using Databricks and Lakeflow Spark Declarative Pipelines.

By implementing Bronze, Silver and Gold layers, the project provides a structured approach to data ingestion, cleaning, validation and business reporting.

**Key Takeaway:** Bronze stores the raw data, Silver cleans the data, Gold prepares business summaries, and the dashboard presents meaningful insights.

---

**Project Domain:** EdTech / Data Engineering

**Tools:** Databricks | SQL | Lakeflow Spark Declarative Pipelines | Unity Catalog | Medallion Architecture
