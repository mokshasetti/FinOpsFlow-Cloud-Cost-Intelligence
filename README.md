# FinOpsFlow: Cloud Cost Intelligence & Unit Economics Engine

# Project Overview

FinOpsFlow is a cloud cost intelligence and unit economics project designed to analyze cloud spending across Amazon Web Services (AWS) and Microsoft Azure.

The project focuses on processing cloud billing data, standardizing cost information using the FinOps Open Cost and Usage Specification (FOCUS), analyzing expenditure, and understanding the relationship between cloud costs and operational metrics.

# Problem Statement

Cloud service providers maintain billing information in different formats, making it difficult to compare costs and obtain a unified view of cloud expenditure.

FinOpsFlow aims to address this challenge by developing a common data processing and analytics pipeline that helps analyze cloud spending, identify unusual cost patterns, and calculate unit economics.

# Project Objectives

- Ingest and process cloud billing datasets.
- Standardize billing information using FOCUS-compatible structures.
- Analyze cloud expenditure across services and resources.
- Store and query processed data using DuckDB.
- Calculate cost per active user and cost per API request.
- Identify unusual spending patterns through anomaly detection.
- Develop visualizations to communicate cloud cost insights.

# Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data processing |
| Pandas | Data manipulation and analysis |
| Apache Arrow | Columnar data processing |
| DuckDB | Analytical database |
| SQL | Cost analysis and transformations |
| FOCUS | Cloud cost standardization |
| Matplotlib / Seaborn | Data visualization |
| GitHub | Version control |
|dbt | Data transformation and testing|
|ClickHouse	| Planned large-scale OLAP benchmarking|
|Isolation Forest | Cost anomaly detection|
|HTML	| Dashboard presentation|

# Project Modules

1. **Billing Data Ingestion:** Loading and processing cloud billing records.
2. **FOCUS Standardization:** Mapping billing information into a common structure.
3. **Cost Analytics:** Analyzing cloud expenditure using Python and DuckDB.
4. **Unit Economics:** Calculating cost per active user and API request.
5. **Anomaly Detection:** Identifying unusual cloud spending patterns.
6. **Dashboard:** Presenting analytical findings through visualizations.

# Dataset Information

The primary development dataset for this project contains simulated AWS and Azure billing records, including resource-level usage, cost information, and operational metrics.

The dataset is synthetic and is used for project development and demonstration. It does not represent actual customer billing records or official provider exports.

FOCUS sample datasets are maintained separately as schema and mapping references.

# Repository Structure

```text
FinOpsFlow-Cloud-Cost-Intelligence/
│
├── dashboard/
├── data/
│   ├── raw/
│   └── reference/
├── notebooks/
├── outputs/
├── sql/
├── src/
├── .gitignore
└── README.md
```

# Project Status

The FinOpsFlow project has completed its initial billing ingestion and Week 2 FOCUS-aligned normalization and analytics implementation.

Completed components:

- AWS and Azure mock billing data ingestion.
- Parquet-based billing data storage.
- DuckDB analytical database setup and query benchmarking.
- FOCUS-aligned billing normalization.
- dbt staging and analytical transformation models.
- Daily cost, account-level cost, and service-category aggregation.
- Unit economics calculations using synthetic DAU and API activity data.
- Isolation Forest-based anomaly analysis.
- HTML dashboard generation.
- Week 1 and Week 2 implementation documentation and output files.

Pending work:

- ClickHouse 10-million-row performance benchmark.
- Expanded testing with larger datasets.
- Further validation of cost allocation, anomaly detection, and dashboard results.

The project currently uses synthetic billing and operational datasets. Full FOCUS 1.0 certification and the ClickHouse performance target have not yet been established.

# Expected Outcome

A functional cloud cost intelligence pipeline capable of processing billing data, standardizing cost information, analyzing expenditure, calculating unit economics, and presenting insights through a dashboard.
