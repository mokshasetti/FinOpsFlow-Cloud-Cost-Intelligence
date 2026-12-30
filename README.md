# FinOpsFlow: Cloud Cost Intelligence & Unit Economics Engine

## Project Overview

FinOpsFlow is a cloud cost intelligence and unit economics project designed to analyze cloud spending across Amazon Web Services (AWS) and Microsoft Azure.

The project focuses on processing cloud billing data, standardizing cost information using the FinOps Open Cost and Usage Specification (FOCUS), analyzing expenditure, and understanding the relationship between cloud costs and operational metrics.

## Problem Statement

Cloud service providers maintain billing information in different formats, making it difficult to compare costs and obtain a unified view of cloud expenditure.

FinOpsFlow aims to address this challenge by developing a common data processing and analytics pipeline that helps analyze cloud spending, identify unusual cost patterns, and calculate unit economics.

## Project Objectives

- Ingest and process cloud billing datasets.
- Standardize billing information using FOCUS-compatible structures.
- Analyze cloud expenditure across services and resources.
- Store and query processed data using DuckDB.
- Calculate cost per active user and cost per API request.
- Identify unusual spending patterns through anomaly detection.
- Develop visualizations to communicate cloud cost insights.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data processing |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical computations |
| Apache Arrow / Parquet | Columnar data processing and storage |
| DuckDB | Analytical database |
| SQL | Data querying and transformations |
| FOCUS | Cloud cost standardization |
| dbt | Data transformation and testing |
| Plotly | Interactive data visualization |
| Matplotlib / Seaborn | Data visualization |
| Isolation Forest | Cost anomaly detection |
| HTML | Dashboard presentation |
| Google Colab | Development and execution |
| GitHub | Version control |
| ClickHouse | Planned large-scale OLAP benchmarking |

## Project Modules

1. **Billing Data Ingestion:** Loading and processing cloud billing records.
2. **FOCUS Standardization:** Mapping billing information into a common structure.
3. **Cost Analytics:** Analyzing cloud expenditure using Python and DuckDB.
4. **Unit Economics:** Calculating cost per active user and API request.
5. **Anomaly Detection:** Identifying unusual cloud spending patterns.
6. **Dashboard:** Presenting analytical findings through visualizations.

## Dataset Information

The primary development dataset contains simulated AWS and Azure billing records, including resource-level usage and cost information.

Additional synthetic operational datasets provide daily active-user and API activity metrics for unit economics calculations.

The datasets are synthetic and are used for project development and demonstration. They do not represent actual customer billing records or official provider exports.

FOCUS sample datasets are maintained separately as schema and mapping references.

## Implementation Progress

### Week 1 – Billing Data Ingestion and Storage

- Generated synthetic AWS and Azure billing datasets.
- Created a common billing data structure.
- Converted billing CSV files into Parquet format.
- Configured DuckDB for analytical queries.
- Performed data quality checks for missing values and duplicate records.
- Created a larger benchmark dataset containing 1,703,200 records.
- Evaluated monthly cost aggregation query performance.

### Week 2 – FOCUS Standardization and Cost Analytics

- Developed FOCUS-aligned billing normalization for AWS and Azure.
- Standardized provider-specific billing information into a common schema.
- Developed dbt transformation models and data tests.
- Performed daily cost, account-level cost, and service-category aggregation.
- Integrated basic anomaly detection using Isolation Forest.
- Developed an initial HTML dashboard.
- Evaluated analytical query and transformation results.

### Week 3 – Unit Economics and Cost Efficiency Analysis

- Integrated standardized cloud billing data with synthetic daily active-user activity data.
- Developed daily unit economics transformations.
- Implemented shared cloud cost allocation across user segments.
- Calculated cost per active user.
- Calculated cost per API request.
- Developed API cost efficiency analysis.
- Created three dbt transformation models for unit economics, user-segment allocation, and API cost efficiency.
- Executed dbt tests and validated transformation outputs.
- Generated CSV analytical reports and an interactive HTML dashboard.

**Week 3 validation results:**

| Metric | Result |
|---|---:|
| Billing records analysed | 6 |
| Daily activity records | 3 |
| Joined daily records | 3 |
| Total cloud cost | $87.90 |
| Total active-user days | 4,978 |
| Total API requests | 297,716 |
| Average cost per active user | $0.018737 |
| Average cost per API request | $0.000320 |
| dbt models | 3 |
| dbt tests passed | 11 |
| Warnings | 0 |
| Errors | 0 |

### Week 4 – Anomaly Detection and Dashboard Refinement

The Week 4 implementation focuses on:

- Daily cloud spending anomaly analysis.
- Resource-level spending analysis.
- Consolidated anomaly reporting.
- Provider-to-service-to-resource Sankey visualization.
- Resource cost-per-active-day analysis.
- Dashboard refinement and output validation.

The Week 4 implementation is under development and its final outputs are subject to validation.

## Repository Structure

```text
FinOpsFlow-Cloud-Cost-Intelligence/
│
├── dashboard/
├── data/
│   ├── raw/
│   ├── processed/
│   └── reference/
│
├── dbt_finopsflow/
├── dbt_finopsflow_week3/
│   ├── dbt_project.yml
│   └── models/
│       ├── marts/
│       └── schema.yml
│
├── docs/
│   ├── final_project_status.md
│   ├── week1_implementation_summary.md
│   ├── week2_implementation_summary.md
│   ├── week2_validation_and_benchmark_status.md
│   └── week3_implementation_summary.md
│
├── notebooks/
├── outputs/
│   ├── week1/
│   ├── week2/
│   └── week3/
│
├── sql/
├── src/
├── .gitignore
└── README.md
```

## Project Status

**Completed implementation:**

- AWS and Azure mock billing data ingestion.
- Parquet-based billing data storage.
- DuckDB analytical database setup and query benchmarking.
- FOCUS-aligned billing normalization.
- dbt staging and analytical transformation models.
- Daily and service-level cost aggregation.
- Unit economics calculations using synthetic DAU and API activity data.
- Cost allocation by user segment.
- API cost efficiency analysis.
- Initial Isolation Forest anomaly analysis.
- HTML dashboard generation.
- Week 1, Week 2, and Week 3 implementation documentation and analytical outputs.

**Remaining work:**

- Complete and validate Week 4 anomaly detection and dashboard refinements.
- Upload and verify all Week 4 outputs.
- Complete final project documentation and presentation.
- ClickHouse 10-million-row performance benchmark, which remains uncompleted because a ClickHouse server was unavailable during the earlier benchmark attempt.
- Further validation using larger datasets.

The project currently uses synthetic billing and operational datasets. Full FOCUS 1.0 certification and the ClickHouse performance target have not been established.

## Expected Outcome

A functional cloud cost intelligence pipeline capable of processing billing data, standardizing cost information, analyzing expenditure, calculating unit economics, identifying potential spending anomalies, and presenting cloud cost insights through dashboards.
