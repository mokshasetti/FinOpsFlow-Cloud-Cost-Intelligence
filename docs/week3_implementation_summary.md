# Week 3 Implementation Summary – FinOpsFlow

## 1. Objective

Week 3 focused on extending FinOpsFlow with cloud cost unit economics by integrating standardised cloud billing data with daily active user (DAU) activity data.

## 2. Implementation

- Integrated cloud billing data with daily active user activity data using Python and Pandas.
- Developed transformations to calculate daily cloud cost and active-user metrics.
- Implemented shared cloud cost allocation across user segments.
- Calculated cost per active user and cost per API request.
- Developed API cost efficiency analysis.
- Created three dbt transformation models for daily unit economics, user-segment cost allocation and API cost efficiency.
- Applied data validation and dbt tests to check transformation outputs.
- Developed a Plotly-based HTML dashboard to present unit economics metrics.

## 3. Tools and Technologies

- Python
- Pandas and NumPy
- DuckDB
- dbt
- Plotly
- Google Colab
- GitHub

## 4. Validation Results

- Billing records analysed: 6
- Daily activity records: 3
- Joined daily records: 3
- Total cloud cost: $87.90
- Total active-user days: 4,978
- Total API requests: 297,716
- Average cost per active user: $0.018737
- Average cost per API request: $0.000320
- dbt models: 3
- dbt tests passed: 11
- Warnings: 0
- Errors: 0

## 5. Challenges

Integrating billing and user activity datasets required consistent date handling and validation of join results. Cost allocation logic also needed to account for shared cloud expenses across user segments.

## 6. Outcome

The Week 3 implementation established a unit economics analysis layer that connects cloud infrastructure spending with user activity and API consumption. The resulting CSV reports and HTML dashboard provide visibility into cloud cost efficiency.

## 7. Next Steps

Week 4 focuses on improving anomaly detection, analysing resource-level spending patterns and refining the FinOpsFlow dashboard with a Sankey cost-flow visualisation.
