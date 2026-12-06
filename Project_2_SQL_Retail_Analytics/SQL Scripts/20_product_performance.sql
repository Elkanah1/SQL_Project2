SELECT
    p.product_id,
    p.product_name,
    p.category,

    SUM(s.quantity) AS UnitsSold,

    COUNT(DISTINCT s.order_id) AS TotalOrders,

    ROUND(SUM(s.sales_amount), 2)
        AS TotalRevenue,

    ROUND(SUM(s.total_cost), 2)
        AS TotalCost,

    ROUND(SUM(s.sales_amount - s.total_cost), 2)
        AS TotalProfit,

    ROUND(
        100.0 * SUM(s.sales_amount - s.total_cost)
        / NULLIF(SUM(s.sales_amount), 0),
        2
    ) AS ProfitMarginPercent

FROM sales AS s

JOIN products AS p
    ON s.product_id = p.product_id

GROUP BY
    p.product_id,
    p.product_name,
    p.category

ORDER BY TotalRevenue DESC;