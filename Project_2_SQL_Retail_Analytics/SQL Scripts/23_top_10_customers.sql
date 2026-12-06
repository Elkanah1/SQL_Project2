SELECT
    c.customer_id,
    c.customer_name,
    c.segment,
    c.customer_city,

    COUNT(DISTINCT s.order_id) AS TotalOrders,

    ROUND(SUM(s.sales_amount), 2)
        AS TotalRevenue,

    ROUND(SUM(s.sales_amount - s.total_cost), 2)
        AS TotalProfit

FROM sales AS s

JOIN customers AS c
    ON s.customer_id = c.customer_id

GROUP BY
    c.customer_id,
    c.customer_name,
    c.segment,
    c.customer_city

ORDER BY TotalRevenue DESC

LIMIT 10;