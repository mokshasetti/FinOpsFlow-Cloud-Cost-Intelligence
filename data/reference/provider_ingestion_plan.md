# Provider-Specific Billing Ingestion Plan

## 1. Overview

FinOpsFlow processes cloud billing information from Amazon Web Services (AWS) and Microsoft Azure.

Since cloud providers represent billing information using different field names and structures, the project requires provider-specific ingestion logic.

## 2. AWS Billing Ingestion

The AWS ingestion component will process mock AWS Cost and Usage Report (CUR) data.

The ingestion process will:
- Load the mock AWS billing input.
- Inspect the available billing fields.
- Identify relevant usage and cost information.
- Prepare records for conversion into the common project schema.
- Export the processed records into Parquet format.

## 3. Azure Billing Ingestion

The Azure ingestion component will process mock Azure billing data.

The ingestion process will:
- Load the mock Azure billing input.
- Inspect the available billing fields.
- Identify relevant usage and cost information.
- Prepare records for conversion into the common project schema.
- Export the processed records into Parquet format.

## 4. Common Project Schema

The provider-specific ingestion components will prepare billing records for a shared project schema.

This will support consistent analysis across AWS and Azure.

## 5. Output Format

The processed provider datasets will be stored in Parquet format for analytical processing using DuckDB.

## 6. Validation

The ingestion process will include checks for:
- Record counts.
- Column names.
- Data types.
- Missing values.
- Output file availability.

## 7. Development Note

The current development work uses synthetic billing data and mock provider-specific input structures. These inputs are intended for implementation and testing and are not actual provider billing exports.

The provider-specific ingestion implementation and validation results will be documented after execution.
