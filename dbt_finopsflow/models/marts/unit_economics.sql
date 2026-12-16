WITH daily_cost AS (
    SELECT
        UsageDate,
        SUM(EffectiveCost) AS TotalCloudCost
    FROM {{ ref('stg_focus_billing') }}
    GROUP BY UsageDate
)

SELECT
    CAST(c.UsageDate AS DATE) AS UsageDate,
    c.TotalCloudCost,
    u.DailyActiveUsers,
    u.PremiumUsers,
    u.APIRequests,

    c.TotalCloudCost /
        NULLIF(u.DailyActiveUsers, 0)
        AS CostPerActiveUser,

    c.TotalCloudCost /
        NULLIF(u.PremiumUsers, 0)
        AS CostPerPremiumUser,

    c.TotalCloudCost /
        NULLIF(u.APIRequests, 0)
        AS CostPerAPIRequest

FROM daily_cost c
INNER JOIN {{ ref('daily_active_users') }} u
    ON CAST(c.UsageDate AS DATE) =
       CAST(u.UsageDate AS DATE)
