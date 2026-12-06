SELECT
    c.segment,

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

JOIN customers AS c
    ON s.customer_id = c.customer_id

GROUP BY c.segment

ORDER BY TotalRevenue DESC;