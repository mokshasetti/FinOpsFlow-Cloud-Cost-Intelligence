# Week 2 Implementation Summary: FOCUS Normalization and dbt

## 1. Objective

Normalize AWS and Microsoft Azure billing data into a common FOCUS-aligned project schema and configure dbt transformations for cloud cost analytics.

## 2. FOCUS Normalization

- Mapped AWS billing records into a unified project schema.
- Mapped Azure billing records into the same schema.
- Combined both providers into one normalized dataset.
- Created 6 mock billing records with 21 selected fields.
- Exported normalized billing data to CSV and Parquet.

Note: The implementation uses selected FOCUS-aligned fields and a project-derived UsageDate field. Complete FOCUS 1.0 certification has not been established.

## 3. DuckDB and dbt

- Configured DuckDB as the analytical database.
- Created a staging model for normalized billing records.
- Created daily cost aggregation.
- Created account-level cost aggregation.
- Created service-category cost aggregation.
- Created a unit economics model joining cloud billing and daily active user data.

The dbt build completed successfully with 1 seed, 4 table models, 1 source and 7 passing data tests.

## 4. Unit Economics

Generated synthetic daily active user and API request data and calculated cost-per-user metrics.

## 5. Anomaly Analysis

Implemented Isolation Forest-based anomaly analysis.

No anomalies were detected in the current small mock dataset.

## 6. Dashboard

Generated an HTML dashboard containing cloud spending, user activity, unit economics, provider, service and anomaly visualizations.

## 7. Performance Benchmark

The planned 10-million-row ClickHouse benchmark was not completed because a ClickHouse server was unavailable. The sub-second performance target remains pending verification.

## 8. Deliverables

- Week 2 Jupyter notebook.
- Normalized billing CSV and Parquet datasets.
- dbt project and SQL models.
- Daily active users seed.
- Unit economics outputs.
- Anomaly analysis outputs.
- HTML dashboard.
- Validation summary.
