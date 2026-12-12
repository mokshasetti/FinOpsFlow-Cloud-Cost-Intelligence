# FinOpsFlow – Dataset Data Dictionary

## 1. Overview

This document describes the fields in the synthetic cloud billing dataset used in the FinOpsFlow project.

The dataset contains simulated billing records from Amazon Web Services (AWS) and Microsoft Azure. It includes billing periods, account details, cloud services, resource information, usage measurements, cost values, and operational metrics.

The dataset contains 18,000 records, with 9,000 records for each cloud provider.

**Note:** The dataset is synthetic and already follows a common project schema. It is not a collection of unmodified native AWS CUR and Azure billing exports.

## 2. Dataset Fields

### A. Billing and Provider Information

| Column | Description |
|---|---|
| UsageDate | Date associated with the recorded cloud usage. |
| BillingPeriodStart | Starting date of the billing period. |
| BillingPeriodEnd | Ending date of the billing period. |
| BillingCurrency | Currency used to represent billing amounts. |
| ProviderName | Identifies the cloud provider, such as AWS or Azure. |
| PublisherName | Name of the publisher associated with the cloud service. |
| InvoiceIssuerName | Entity identified as issuing the billing invoice. |

### B. Account and Service Information

| Column | Description |
|---|---|
| AccountId | Identifier of the cloud account. |
| SubAccountId | Identifier of a sub-account associated with the account. |
| ServiceCategory | Broad category of the cloud service. |
| ServiceName | Name of the cloud service. |

### C. Resource and Organization Information

| Column | Description |
|---|---|
| ResourceId | Unique identifier associated with a cloud resource. |
| ResourceName | Name assigned to the cloud resource. |
| ResourceType | Type or classification of the cloud resource. |
| Region | Cloud region associated with the resource or usage. |
| AvailabilityZone | Availability zone associated with the resource. |
| Environment | Environment classification, such as development or production. |
| Team | Team associated with the resource or expenditure. |

### D. Charge and Pricing Information

| Column | Description |
|---|---|
| ChargeCategory | Broad category describing the type of charge. |
| ChargeClass | Classification of the billing charge. |
| PricingCategory | Category describing the pricing arrangement. |
| PricingUnit | Unit used for the listed or contracted unit price. |

### E. Usage Information

| Column | Description |
|---|---|
| ConsumedQuantity | Quantity of cloud resources consumed. |
| ConsumedUnit | Unit used to measure the consumed quantity. |

### F. Cost Information

| Column | Description |
|---|---|
| ListUnitPrice | Listed price per pricing unit. |
| ContractedUnitPrice | Contracted price per pricing unit. |
| ListCost | Cost calculated using the listed pricing basis. |
| ContractedCost | Cost calculated using the contracted pricing basis. |
| BilledCost | Billing amount represented for the record. |
| EffectiveCost | Effective cost value represented for the record. |

### G. Operational Metrics and Data Quality

| Column | Description |
|---|---|
| DailyActiveUsers | Daily active-user metric associated with the record. |
| APIRequests | Number of API requests represented by the associated operational metric. |
| IsSyntheticAnomaly | Boolean indicator identifying a simulated anomaly. |
| DataOrigin | Identifies the origin or source classification of the record. |

## 3. Dataset Summary

| Attribute | Value |
|---|---|
| Total records | 18,000 |
| Cloud providers | AWS and Azure |
| AWS records | 9,000 |
| Azure records | 9,000 |
| Total columns | 34 |
| Dataset type | Synthetic cloud billing data |
| File format used for analysis | CSV and Parquet |
| Analytical database | DuckDB |

## 4. Purpose of the Data Dictionary

This data dictionary provides a reference for understanding the dataset structure and its fields.

It supports the next stages of FinOpsFlow, including:

- Cloud billing data standardization.
- FOCUS-compatible field mapping.
- Cost analysis using DuckDB and SQL.
- Resource and service-level expenditure analysis.
- Unit economics calculations using operational metrics.

## 5. Important Note

The current development dataset uses a common synthetic schema for both AWS and Azure records. The field descriptions document this project dataset and should not be interpreted as proof that native provider billing formats have already been ingested or fully mapped to the FOCUS specification.
