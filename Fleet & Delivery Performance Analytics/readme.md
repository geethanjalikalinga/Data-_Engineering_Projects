# 🚚 Fleet & Delivery Performance Analytics
### End-to-End Data Engineering Project

An end-to-end Data Engineering project built using **Databricks, PySpark, Delta Lake, Lakeflow Spark Declarative Pipelines (SDP), and Databricks Workflows** to analyze fleet operations and delivery performance.

## 📌 Project Overview

This project focuses on analyzing courier delivery operations across three major Indian cities: **Delhi, Mumbai, and Bengaluru**.

The company manages drivers, vehicles, routes, and delivery records through four separate CSV files. The objective is to build an automated data pipeline that ingests, cleans, validates, transforms, and analyzes logistics data to identify delivery delays, driver performance, and vehicle efficiency.

The project follows the **Medallion Architecture (Bronze, Silver, and Gold)** to ensure data quality and reliable analytics.

## 🎯 Business Objectives

- Identify delayed deliveries and understand delay reasons.
- Analyze driver performance and delivery success rates.
- Evaluate vehicle utilization and breakdown-related delays.
- Clean and validate raw datasets.
- Separate valid and rejected records.
- Build analytics-ready Gold tables.
- Automate pipeline execution using Databricks Workflows.
- Develop an interactive delivery and fleet analytics dashboard.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Databricks | Data Engineering platform |
| Python | Data processing |
| PySpark | Data transformation |
| Delta Lake | Data storage |
| Lakeflow SDP | Pipeline development |
| Auto Loader | File ingestion |
| Medallion Architecture | Data organization |
| Databricks Workflows | Pipeline orchestration |
| Databricks AI/BI Dashboard | Data visualization |
| SQL | Data validation and analysis |

## 📂 Dataset Description

The project uses four synthetic CSV datasets covering January to June 2026.

| Dataset | Rows | Description |
|---|---:|---|
| drivers.csv | 47 | Driver information |
| vehicles.csv | 38 | Vehicle information |
| routes.csv | 25 | Route information |
| deliveries.csv | 4,440 | Delivery transactions |

**Note:** The datasets are synthetic and do not contain real customer or driver information.

## 🏗️ Project Architecture

The project follows the Medallion Architecture:

### 1. Bronze Layer – Raw Data Ingestion
- Ingested four CSV files using Auto Loader.
- Preserved original source data.
- Maintained source columns as strings.
- Added ingestion timestamp and source file name.
- Stored raw data as Delta streaming tables.

**Tables:**
- bronze_drivers
- bronze_vehicles
- bronze_routes
- bronze_deliveries

### 2. Silver Layer – Data Cleaning and Validation

