
WITH daily_metrics AS (
    SELECT
        UsageDate,
        TotalCloudCost,
        DailyActiveUsers,
        PremiumUsers,
        StandardUsers
    FROM {{ ref('daily_unit_economics') }}
),

allocation AS (
    SELECT
        *,
        PremiumUsers * 1.0
            / NULLIF(DailyActiveUsers, 0)
            AS PremiumUserShare,

        StandardUsers * 1.0
            / NULLIF(DailyActiveUsers, 0)
            AS StandardUserShare

    FROM daily_metrics
)

SELECT
    UsageDate,
    TotalCloudCost,
    DailyActiveUsers,
    PremiumUsers,
    StandardUsers,
    PremiumUserShare,
    StandardUserShare,

    TotalCloudCost * PremiumUserShare
        AS PremiumAllocatedCost,

    TotalCloudCost * StandardUserShare
        AS StandardAllocatedCost,

    (TotalCloudCost * PremiumUserShare)
        / NULLIF(PremiumUsers, 0)
        AS CostPerPremiumUser,

    (TotalCloudCost * StandardUserShare)
        / NULLIF(StandardUsers, 0)
        AS CostPerStandardUser,

    TotalCloudCost
        - (
            TotalCloudCost * PremiumUserShare
            + TotalCloudCost * StandardUserShare
        ) AS AllocationDifference

FROM allocation
