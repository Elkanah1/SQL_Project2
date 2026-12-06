WITH CustomerOrders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS TotalOrders,
        SUM(sales_amount) AS TotalRevenue,
        SUM(sales_amount - total_cost) AS TotalProfit
    FROM sales
    GROUP BY customer_id
)

SELECT
    CASE
        WHEN TotalOrders = 1 THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END AS CustomerType,

    COUNT(*) AS NumberOfCustomers,

    SUM(TotalOrders) AS TotalOrders,

    ROUND(SUM(TotalRevenue), 2)
        AS TotalRevenue,

    ROUND(SUM(TotalProfit), 2)
        AS TotalProfit

FROM CustomerOrders

GROUP BY CustomerType

ORDER BY TotalRevenue DESC;