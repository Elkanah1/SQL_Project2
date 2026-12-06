WITH CustomerRevenue AS (
    SELECT
        c.customer_id,
        SUM(s.sales_amount) AS Revenue
    FROM sales AS s
    JOIN customers AS c
        ON s.customer_id = c.customer_id
    GROUP BY c.customer_id
),

Top10 AS (
    SELECT Revenue
    FROM CustomerRevenue
    ORDER BY Revenue DESC
    LIMIT 10
)

SELECT
    ROUND(SUM(Top10.Revenue), 2)
        AS Top10CustomerRevenue,

    ROUND(
        (SELECT SUM(sales_amount) FROM sales), 2
    ) AS OverallRevenue,

    ROUND(
        100.0 * SUM(Top10.Revenue) /
        (SELECT SUM(sales_amount) FROM sales),
        2
    ) AS RevenueContributionPercent

FROM Top10;