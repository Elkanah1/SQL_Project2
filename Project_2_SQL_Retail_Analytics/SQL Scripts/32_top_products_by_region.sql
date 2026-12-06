WITH RegionalProductSales AS (
    SELECT
        s.region,
        p.product_id,
        p.product_name,
        p.category,

        SUM(s.quantity) AS UnitsSold,

        SUM(s.sales_amount) AS TotalRevenue,

        SUM(s.sales_amount - s.total_cost)
            AS TotalProfit

    FROM sales AS s

    JOIN products AS p
        ON s.product_id = p.product_id

    GROUP BY
        s.region,
        p.product_id,
        p.product_name,
        p.category
),

RankedProducts AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY region
            ORDER BY TotalRevenue DESC
        ) AS RevenueRank

    FROM RegionalProductSales
)

SELECT
    region,
    RevenueRank,
    product_name,
    category,
    UnitsSold,

    ROUND(TotalRevenue, 2) AS TotalRevenue,

    ROUND(TotalProfit, 2) AS TotalProfit

FROM RankedProducts

WHERE RevenueRank <= 3

ORDER BY region, RevenueRank;