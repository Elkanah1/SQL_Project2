SELECT
    s.region,
    c.segment,

    COUNT(DISTINCT c.customer_id) AS TotalCustomers,

    COUNT(DISTINCT s.order_id) AS TotalOrders,

    ROUND(SUM(s.sales_amount), 2)
        AS TotalRevenue,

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

GROUP BY
    s.region,
    c.segment

ORDER BY
    s.region,
    TotalRevenue DESC;