
SELECT
    UsageDate,
    TotalCloudCost,
    APIRequests,

    TotalCloudCost
        / NULLIF(APIRequests, 0)
        AS CostPerAPIRequest,

    (
        TotalCloudCost
        / NULLIF(APIRequests, 0)
    ) * 1000 AS CostPer1000APIRequests

FROM {{ ref('daily_unit_economics') }}
