#  E-Commerce Sales Data Engineering Pipeline

##  Project Overview

The **E-Commerce Sales Data Engineering Pipeline** is an end-to-end Data Engineering project developed using **Databricks, Python, PySpark, and Lakeflow Spark Declarative Pipelines (SDP)**.

The main objective is to transform raw e-commerce order data into clean, structured, and business-ready datasets using the **Medallion Architecture (Bronze, Silver, and Gold)**.

The project focuses on automated data ingestion, data cleaning, data type conversion, data quality validation, and business-level sales analysis.

##  Project Objectives

- Build an end-to-end data pipeline using Databricks.
- Automate CSV data ingestion using Auto Loader.
- Implement the Medallion Architecture.
- Clean and transform raw e-commerce order data.
- Handle missing values and invalid records.
- Apply business validation rules.
- Prepare analytical datasets for sales performance analysis.

##  Architecture

The project follows the Medallion Architecture:

**Source CSV → Bronze Layer → Silver Layer → Gold Layer**

###  Bronze Layer – Raw Data Ingestion

- Ingested e-commerce order data from CSV files using Databricks Auto Loader.
- Used Lakeflow Spark Declarative Pipelines for pipeline development.
- Preserved original source data without business-level cleaning.
- Added ingestion metadata:
  - `ingestion_timestamp`
  - `source_file_name`
- Stored the raw data in the Bronze table: `bronze_orders_sdp`.

###  Silver Layer – Data Cleaning & Transformation

Performed data preparation using Python and PySpark.

Key activities:
- Removed leading and trailing spaces.
- Standardized customer names, cities, product names, and categories.
- Normalized blank values into NULL.
- Converted data types:
  - `order_date` → DATE
  - `quantity` → INTEGER
  - `unit_price` → DECIMAL(12,2)
- Calculated `order_amount` using quantity × unit price.
- Defined business validation rules for required fields, positive quantities, valid prices, dates, and order statuses.
- Created separate outputs for valid and rejected records:
  - `silver_orders`
  - `silver_orders_rejected`

###  Gold Layer – Business Analytics

Prepared business-level datasets using PySpark aggregations and Lakeflow Spark Declarative Pipelines.

The planned Gold layer includes:

| Table | Purpose |
|---|---|
| `gold_delivered_orders` | Preparation of delivered orders |
| `gold_city_sales` | City-wise sales performance |
| `gold_category_sales` | Category-wise sales analysis |
| `gold_product_sales` | Product-wise sales performance |
| `gold_payment_analysis` | Payment-mode analysis |
| `gold_order_summary` | Order status and lifecycle analysis |
| `gold_sales_summary` | Overall sales KPIs |

Revenue-based analysis focuses on delivered orders to avoid including cancelled, returned, pending, and shipped orders in delivered sales.

##  Technologies Used

- **Platform:** Databricks Free Edition
- **Programming Language:** Python
- **Data Processing:** PySpark / Apache Spark
- **Data Ingestion:** Databricks Auto Loader
- **Pipeline Development:** Lakeflow Spark Declarative Pipelines
- **Storage:** Delta Tables
- **Architecture:** Medallion Architecture
- **Data Format:** CSV

##  Dataset Details

**Source File:** `ecommerce_orders.csv`

The dataset contains the following columns:

- order_id
- order_date
- customer_id
- customer_name
- city
- product_name
- category
- quantity
- unit_price
- payment_mode
- order_status

##  Business Insights

The analytical datasets are designed to help understand:

- Which cities generate higher sales revenue?
-Which product categories perform better?

Which products contribute more to revenue?

How do different payment modes perform?

How are orders distributed across different statuses?

What is the overall delivered sales performance?

💡 Key Learning Outcomes

Through this project, I gained practical experience in:

Building data pipelines using Databricks.

Implementing Medallion Architecture.

Working with PySpark DataFrames.

Automating data ingestion using Auto Loader.

Applying data cleaning and transformation techniques.

Implementing data quality validation.

Managing valid and rejected records.

Creating business-oriented analytical datasets.

Implementation Status

The project documentation records the Bronze ingestion implementation, initial Silver transformations, and creation of the valid and rejected Silver tables. Gold aggregation development has progressed through delivered-order preparation, city-wise sales, category-wise sales, product-wise sales, and payment analysis. The order summary and overall sales summary remain pending, and runtime validation of the pipeline outputs is still to be confirmed.

 Author

Geethanjali Kalinga

B.Tech – Electronics and Communication Engineering

Aspiring Data Analyst | Data Engineering Enthusiast

