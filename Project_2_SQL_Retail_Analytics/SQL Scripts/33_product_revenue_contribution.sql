WITH ProductRevenue AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(s.sales_amount) AS TotalRevenue

    FROM sales AS s

    JOIN products AS p
        ON s.product_id = p.product_id

    GROUP BY
        p.product_id,
        p.product_name,
        p.category
),

RevenueContribution AS (
    SELECT
        *,
        SUM(TotalRevenue) OVER (
            ORDER BY TotalRevenue DESC, product_id
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS CumulativeRevenue

    FROM ProductRevenue
)

SELECT
    product_id,
    product_name,
    category,

    ROUND(TotalRevenue, 2) AS TotalRevenue,

    ROUND(
        100.0 * TotalRevenue /
        (SELECT SUM(TotalRevenue) FROM ProductRevenue),
        2
    ) AS RevenueContributionPercent,

    ROUND(
        100.0 * CumulativeRevenue /
        (SELECT SUM(TotalRevenue) FROM ProductRevenue),
        2
    ) AS CumulativeRevenuePercent

FROM RevenueContribution

ORDER BY TotalRevenue DESC;