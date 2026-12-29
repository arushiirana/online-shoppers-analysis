
# Online Shopping Behaviour & Conversion Analysis

## Project Overview

This project analyzes online shopping sessions to understand visitor behaviour and purchase conversion patterns.

The objective is to explore how users interact with an e-commerce website, identify factors associated with successful purchases, and generate data-driven business insights.

## Dataset

**Dataset Name:** Online Shoppers Purchasing Intention Dataset

**Source:** Official UCI Machine Learning Repository

**Dataset ID:** 468

[View Official Dataset](https://archive.ics.uci.edu/dataset/468/online+shoppers+purchasing+intention+dataset)

### Dataset Information

- Total Records: 12,330 website sessions
- Total Columns: 18 (17 input features + Revenue)
- File Format: CSV
- File Name: `online_shoppers_intention.csv`
- Original File Size: Approximately 1 MB

The dataset contains information about website visitor sessions and whether visitors completed a purchase.

## Tools & Technologies

- SQL Server – Data storage, cleaning, transformation and analysis
- Microsoft Excel – Data exploration and analysis
- Python – Data analysis using Pandas, NumPy and visualization libraries
- Power BI – Interactive dashboard and visualization

## Project Workflow

The project follows a Medallion Architecture:

### 1. Bronze Layer – Raw Data

- Created the Bronze table.
- Loaded the original dataset into SQL Server.
- Performed initial data exploration.
- Checked missing values, duplicates and distinct values.

### 2. Silver Layer – Cleaned Data

- Converted raw columns into appropriate data types.
- Removed duplicate records using ROW_NUMBER().
- Used TRY_CONVERT() and TRIM() for data cleaning.
- Performed data quality checks.
- Retained 12,205 records after deduplication.

### 3. Gold Layer – Business Analysis

Created seven business-focused analytical views:

1. Overall Conversion Analysis
2. Monthly Conversion Analysis
3. Visitor Analysis
4. Weekend Conversion Analysis
5. Traffic Analysis
6. Technology Analysis
7. Engagement Analysis

Additional activities:
- Created reusable SQL views for business reporting.
- Performed Gold layer data quality checks.
- Validated analytical view outputs and row counts.

## Repository Structure

```text
online-shoppers-analysis/
│
├── scripts/
│   ├── init_database.sql
│   │
│   ├── bronze/
│   │   ├── ddl_bronze.sql
│   │   ├── load_bronze.sql
│   │   └── bronze_quality_checks.sql
│   │
│   ├── silver/
│   │   ├── ddl_silver.sql
│   │   ├── load_silver.sql
│   │   └── silver_quality_checks.sql
│   │
│   └── gold/
│       ├── gold_views.sql
│       ├── gold_quality_checks.sql
│       └── gold_analysis.sql
│
├── analysis/
│   ├── business_interpretation.md
│   └── eda_findings.md
│
├── python/
│   ├── eda.py
│   └── requirements.txt
│
└── README.md
```

## Project Status

- [x] Bronze Layer
- [x] Silver Layer
- [x] Gold Layer
- [ ] Exploratory Data Analysis
- [ ] Power BI Dashboard

## Key Objectives

- Understand visitor behaviour.
- Analyze purchase conversion patterns.
- Identify differences between visitor types.
- Discover factors associated with purchasing decisions.
- Generate actionable business recommendations.

## Author

**Arushi Rana**

MCA Graduate | Aspiring Data Analyst

- GitHub: [arushiirana](https://github.com/arushiirana)
- LinkedIn: [LinkedIn Profile](https://www.linkedin.com/in/arushi-rana-)
