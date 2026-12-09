#  Manufacturing Production & Quality Analytics
### End-to-End Data Engineering Project | Databricks | PySpark | Delta Lake

##  Project Overview

This project focuses on building an end-to-end data engineering pipeline for a manufacturing company to analyze production performance, machine efficiency, product quality, and machine downtime.

The company maintains operational information across multiple CSV files. Managing and analyzing these files manually makes it difficult to identify production issues, monitor machine performance, and maintain data accuracy.

To address these challenges, I designed a scalable data pipeline using **Databricks, PySpark, Delta Lake, Lakeflow Spark Declarative Pipelines, and Medallion Architecture**.

The pipeline ingests raw manufacturing data, performs data cleaning and validation, separates valid and rejected records, creates business-level analytical tables, and delivers insights through a Databricks AI/BI Dashboard.

##  Business Problem

Manufacturing data is maintained in separate files, making it difficult for production teams to generate reliable reports.

The major challenges include:

- Missing machine and production identifiers.
- Duplicate production records.
- Inconsistent factory and product information.
- Invalid production quantities.
- Incorrect dates and timestamps.
- Defective units exceeding inspected units.
- Invalid machine downtime records.
- Lack of centralized production and quality analytics.

**Solution:** Developed an automated data engineering pipeline to clean, validate, transform, and analyze manufacturing data.

##  Technology Stack

| Technology | Purpose |
|---|---|
| Databricks | Data engineering platform |
| PySpark | Data processing and transformation |
| Delta Lake | Reliable data storage |
| Lakeflow Spark Declarative Pipelines | Pipeline development and execution |
| Auto Loader | Automated CSV ingestion |
| Medallion Architecture | Bronze, Silver, and Gold data processing |
| Databricks Workflows | Pipeline orchestration |
| Databricks AI/BI Dashboard | Data visualization and reporting |
| SQL | Data validation and analytics |
| Python | Data engineering logic |

##  Source Datasets

The project uses four CSV files:

| Dataset | Description |
|---|---|
| `machines.csv` | Machine details, factory information, production lines, and machine capacity |
| `production.csv` | Production activities, planned output, actual output, and running time |
| `quality_inspections.csv` | Inspected units, defective units, good units, and defect types |
| `machine_downtime.csv` | Machine downtime duration, downtime reasons, and maintenance requirements |

These datasets are connected using machine IDs and production IDs.

##  Project Architecture – Medallion Architecture

The project follows a three-layer Medallion Architecture.

### 1. Bronze Layer – Raw Data Ingestion

The Bronze layer stores the original source data without applying cleaning or transformation.

**Implementation:**
- Ingested four CSV files using Databricks Auto Loader.
- Used PySpark Structured Streaming.
- Preserved source columns as strings.
- Added `ingestion_timestamp`.
- Added `source_file_name`.
- Stored the ingested data as Delta streaming tables.

**Bronze Tables:**
- `bronze_machines`
- `bronze_production`
- `bronze_quality_inspections`
- `bronze_machine_downtime`

### 2. Silver Layer – Data Cleaning & Validation

The Silver layer focuses on improving data quality and preparing reliable records for analytics.

**Data Cleaning Activities:**
- Removed leading and trailing spaces.
- Standardized machine, factory, and product names.
- Converted dates and timestamps into appropriate data types.
- Converted numerical columns into correct data types.
- Handled duplicate records.
- Validated production quantities and machine downtime.
- Applied quality inspection validation rules.
- Converted maintenance flags into Boolean values.

**Data Quality Implementation:**

Created three datasets for each source:

1. Validated staging table – Contains all records with validation status and reasons.
2. Valid records table – Contains records that pass all validation rules.
3. Rejected records table – Contains invalid records with rejection reasons.

**Silver Tables:**

- `silver_machines`
- `silver_machines_rejected`
- `silver_production`
- `silver_production_rejected`
- `silver_quality_inspections`
- `silver_quality_inspections_rejected`
- `silver_machine_downtime`
- `silver_machine_downtime_rejected`

**Important Data Quality Rule:**

Bronze Records = Valid Records + Rejected Records

This reconciliation ensures that every source record is accounted for.

### 3. Gold Layer – Manufacturing Analytics

The Gold layer contains business-ready aggregated datasets created using validated Silver data.

Four analytical tables were developed:

**1. gold_daily_production**
- Daily production analysis.
- Total units produced.
- Ideal production.
- Production runs.
- Output vs. ideal production percentage.
- Factory-wise and product-wise production.

**2. gold_machine_performance**
- Machine-wise production analysis.
- Machine performance percentage.
- Total running minutes.
- Total downtime minutes.
- Production line performance.

**3. gold_quality_analysis**
- Total inspected units.
- Total defective units.
- Total good units.
- Product-wise quality analysis.
- Defect type analysis.
- Defect rate percentage.

**4. gold_downtime_analysis**
- Machine-wise downtime.
- Total downtime minutes.
- Downtime events.
- Downtime reasons.
- Maintenance requirements.

##  Key Business Metrics

The project calculates the following metrics:

| Metric | Calculation |
|---|---|
| Total Production | SUM(units_produced) |
| Ideal Production | SUM(ideal_units) |
| Output vs Ideal % | Actual Units / Ideal Units × 100 |
| Total Production Runs | COUNT(production_id) |
| Total Run Minutes | SUM(run_minutes) |
| Total Downtime | SUM(downtime_minutes) |
| Defect Rate % | Defective Units / Inspected Units × 100 |
| Good Units | SUM(good_units) |

##  Pipeline Orchestration

Implemented Lakeflow Spark Declarative Pipelines to manage Bronze, Silver, and Gold transformations.

Used Databricks Workflows to orchestrate pipeline execution.

**Workflow Tasks:**

1. Execute the Lakeflow SDP pipeline.
2. Run data validation checks.
3. Confirm successful execution.

The workflow provides an organized execution process and supports scheduled pipeline runs.

##  Dashboard – Manufacturing Analytics

Developed a Databricks AI/BI Dashboard with three analytical pages.

### Page 1: Production Overview
- Total Units Produced
- Total Ideal Units
- Output vs Ideal %
- Total Production Runs
- Daily Production Trend
- Factory-wise Production
- Product-wise Production
- Product Category Production

### Page 2: Machine Performance
- Total Machines
- Total Units Produced
- Total Run Minutes
- Total Downtime Minutes
- Machine-wise Production
- Machine Performance Percentage
- Production Line Performance
- Machine-wise Downtime

### Page 3: Quality & Downtime
- Total Inspected Units
- Total Defective Units
- Total Good Units
- Defect Rate %
- Defects by Product
- Defect Type Distribution
- Downtime by Reason
- Machine-wise Downtime

**Dashboard Filters:**
- Production Date
- Factory
- Product Category
- Machine
- Production Line
- Defect Type
- Downtime Reason

##  Business Questions Answered

This project is designed to answer important manufacturing business questions:

1. How many units were produced?
2. What is the actual output compared with ideal production?
3. Which factory produced the highest output?
4. Which product category contributes the most production?
5. Which machine produced the highest output?
6. Which machines have the highest downtime?
7. What is the overall defect rate?
8. Which defect type occurs most frequently?
9. Which products have the highest defective units?
10. What are the major reasons for machine downtime?
11. How many records were rejected during data validation?
12. How much source data was successfully processed?

##  Project Deliverables

- Four Bronze tables for raw data ingestion.
- Silver validated, valid, and rejected datasets.
- Four Gold analytical tables.
- One Lakeflow SDP pipeline.
- One Databricks Workflow.
- Data quality validation and reconciliation.
- One AI/BI Dashboard with three pages.

##  End-to-End Workflow

```text
          Four CSV Source Files
                   |
                   ▼
            Auto Loader
                   |
                   ▼
             BRONZE LAYER
             Raw Ingestion
                   |
                   ▼
             SILVER LAYER
        Data Cleaning & Validation
                   |
             ┌─────┴─────┐
             ▼           ▼
        Valid Data   Rejected Data
             |
             ▼
             GOLD LAYER
        Business Analytics
             |
             ▼
       Lakeflow SDP Pipeline
             |
             ▼
       Databricks Workflows
             |
             ▼
        AI/BI Dashboard
             |
             ▼
      Manufacturing Insights
```

##  Key Learnings

Through this project, I gained practical exposure to:

- Building end-to-end data engineering pipelines.
- Working with Databricks and PySpark.
- Understanding Medallion Architecture.
- Ingesting data using Auto Loader.
- Implementing data cleansing and validation.
- Managing valid and rejected records.
- Creating Delta tables and analytical datasets.
- Developing Lakeflow Spark Declarative Pipelines.
- Orchestrating tasks using Databricks Workflows.
- Building manufacturing analytics dashboards.

## 👩‍💻 Author

**Geethanjali Kalinga**

Aspiring Data Analyst | Data Engineering Enthusiast

**Technical Skills:** Python | SQL | PySpark | Databricks | Power BI | MySQL

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

**#DataEngineering #Databricks #PySpark #DeltaLake #Lakeflow #MedallionArchitecture #DataAnalytics #ManufacturingAnalytics**
