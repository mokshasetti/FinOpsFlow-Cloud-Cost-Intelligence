
WITH daily_cost AS (
    SELECT
        CAST(UsageDate AS DATE) AS UsageDate,
        SUM(EffectiveCost) AS TotalCloudCost,
        COUNT(*) AS TotalBillingRecords
    FROM raw.focus_billing
    GROUP BY CAST(UsageDate AS DATE)
),

daily_activity AS (
    SELECT
        CAST(UsageDate AS DATE) AS UsageDate,
        DailyActiveUsers,
        PremiumUsers,
        APIRequests
    FROM raw.daily_active_users
)

SELECT
    c.UsageDate,
    c.TotalCloudCost,
    c.TotalBillingRecords,
    a.DailyActiveUsers,
    a.PremiumUsers,
    a.APIRequests,

    a.DailyActiveUsers - a.PremiumUsers AS StandardUsers,

    c.TotalCloudCost
        / NULLIF(a.DailyActiveUsers, 0)
        AS CostPerActiveUser,

    c.TotalCloudCost
        / NULLIF(a.APIRequests, 0)
        AS CostPerAPIRequest,

    (c.TotalCloudCost
        / NULLIF(a.APIRequests, 0)) * 1000
        AS CostPer1000APIRequests

FROM daily_cost c
INNER JOIN daily_activity a
    ON c.UsageDate = a.UsageDate
