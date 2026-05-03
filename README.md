# 🏗️ Data Warehouse Project

A end-to-end Data Warehouse built on **SQL Server** using the **Medallion Architecture** (Bronze → Silver → Gold), ingesting data from CRM and ERP sources for business analytics and reporting.

---

## 📖 Project Overview

This project demonstrates the full lifecycle of a Data Warehouse — from raw data ingestion to business-ready analytical models — built entirely in SQL Server using industry-standard patterns.

**Data Sources:**
- **CRM System** — Customer info, product catalog, sales transactions (CSV files)
- **ERP System** — Customer demographics, location data, product category hierarchy (CSV files)

**Consumers:**
- BI & Analytics tools (Power BI / Tableau / Metabase)
- Machine Learning pipelines
- Another Business's Purpose

---

## 🏛️ Architecture — Medallion Layers

<img width="1301" height="722" alt="layers drawio" src="https://github.com/user-attachments/assets/0a7a4e16-af6c-49bd-a603-f2e186731928" />


### 🥉 Bronze Layer — Raw Ingestion
- Loads CSV files **as-is** into SQL Server tables
- Strategy: **Full Load** (Truncate & Insert)
- No transformations — preserves exact source data
- Implemented as a **Stored Procedure**: `bronze.load_bronze`
- Includes: execution timing per table, TRY/CATCH error handling

### 🥈 Silver Layer — Cleansed & Standardized
- Transforms Bronze data into clean, consistent, enriched records
- Strategy: **Full Load** (Truncate & Insert)
- Implemented as a **Stored Procedure**: `silver.load_silver`
- Transformations applied:

| Transformation | Example |
|---|---|
| Data Cleansing | Remove trailing spaces: `" Jon"` → `"Jon"` |
| Standardization | Expand codes: `"M"` → `"Married"`, `"R"` → `"Road"` |
| Deduplication | ROW_NUMBER() to keep latest customer record |
| Derived Columns | Extract `prd_key_cat`, `prd_key_sales` from product key |
| Data Enrichment | Normalize CID keys across CRM & ERP for JOIN |
| Invalid Data | Future birthdates → NULL, date `0` values → NULL |
| Business Rules | Derive `sales = qty × price` when one value is missing |

### 🥇 Gold Layer — Business-Ready Models
- Star Schema optimized for analytics
- Implemented as **SQL Views** — always reflects latest Silver data
- 3 objects: 2 Dimensions + 1 Fact table

---

## 📐 Data Model — Star Schema

<img width="820" height="420" alt="star_schema drawio" src="https://github.com/user-attachments/assets/74c0bcf1-0fc7-4f36-bebd-b3fbc8ea8704" />



---

## 🗂️ Repository Structure

```
data-warehouse-project/
├── docs/
│   ├── architecture_medallion Layers.drawio.png
│   ├── data_catalog.md
│   ├── data_flow.drawio.png
│   ├── data_integration.drawio.png
│   ├── data_model.drawio.png
│   └── name conventions.md
├── datasets/
│   ├── source_crm/
│   │   ├── cust_info.csv
│   │   ├── prd_info.csv
│   │   └── sales_details.csv
│   └── source_erp/
│       ├── CUST_AZ12.csv
│       ├── LOC_A101.csv
│       └── PX_CAT_G1V2.csv
├── scripts/
│   ├── bronze/
│   │   ├── ddl_bronze_layer.sql
│   │   └── proc_load_bronze.sql
│   ├── silver/
│   │   └── proc_load_silver.sql
│   ├── gold/
│   │   └── views_gold_layer.sql
│   └── init_database.sql
├── tests/
│   ├── quality_checks_silver.sql
│   └── quality_checks_gold.sql
├── LICENSE
└── README.md
```

---

## ⚙️ Tech Stack

| Component | Technology |
|---|---|
| Database | Microsoft SQL Server |
| ETL | T-SQL Stored Procedures |
| Bulk Load | BULK INSERT |
| Data Model | Star Schema (Medallion Architecture) |
| Source Format | CSV files |

---

## 🚀 How to Run

> ⚠️ **Warning:** Running these scripts will drop and recreate the `DataWarehouse` database. Ensure you have backups before proceeding.

**Step 1 — Initialize the database and schemas:**
```sql
-- Run: scripts/01_init_database.sql
-- Creates: DataWarehouse database + bronze, silver, gold schemas
USE master;
GO
```

**Step 2 — Create Bronze tables and load raw data:**
```sql
-- Run: scripts/02_bronze_ddl.sql  (creates tables)
-- Run: scripts/03_bronze_load.sql (deploys SP)
EXEC bronze.load_bronze;
```

**Step 3 — Transform and load Silver layer:**
```sql
-- Run: scripts/04_silver_ddl.sql  (creates tables)
-- Run: scripts/05_silver_load.sql (deploys SP)
EXEC silver.load_silver;
```

**Step 4 — Create Gold layer views:**
```sql
-- Run: scripts/06_gold_views.sql
-- Views are auto-refreshed — no reload needed
SELECT * FROM gold.dim_customers;
SELECT * FROM gold.dim_products;
SELECT * FROM gold.fact_sales;
```

---

## 👤 About me
Let's stay in touch! Feel free to connect with me on the following platforms:

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/nguy%E1%BB%85n-h%E1%BB%AFu-ph%C3%BAc-99a634404/)
[![Facebook](https://img.shields.io/badge/Facebook-1877F2?style=for-the-badge&logo=facebook&logoColor=white)](https://www.facebook.com/nguyen.phuc.756113)

---

*Built with SQL Server · Medallion Architecture · Star Schema*
