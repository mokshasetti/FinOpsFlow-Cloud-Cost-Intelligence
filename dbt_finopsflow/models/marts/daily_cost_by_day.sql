SELECT
    UsageDate AS Day,
    SUM(EffectiveCost) AS TotalEffectiveCost,
    COUNT(*) AS BillingRecordCount
FROM {{ ref('stg_focus_billing') }}
GROUP BY UsageDate
