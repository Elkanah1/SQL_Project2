SELECT
    c.segment,

    COUNT(DISTINCT c.customer_id) AS TotalCustomers,

    COUNT(DISTINCT s.order_id) AS TotalOrders,

    ROUND(SUM(s.sales_amount), 2) AS TotalRevenue,

    ROUND(
        SUM(s.sales_amount) /
        NULLIF(COUNT(DISTINCT s.order_id), 0),
        2
    ) AS AverageOrderValue,

    ROUND(
        SUM(s.sales_amount) /
        NULLIF(COUNT(DISTINCT c.customer_id), 0),
        2
    ) AS RevenuePerCustomer

FROM customers AS c

JOIN sales AS s
    ON c.customer_id = s.customer_id

GROUP BY c.segment

ORDER BY AverageOrderValue DESC;