SELECT
    customer_city,

    COUNT(DISTINCT order_id) AS TotalOrders,

    COUNT(DISTINCT customer_id) AS TotalCustomers,

    SUM(quantity) AS UnitsSold,

    ROUND(SUM(sales_amount), 2)
        AS TotalRevenue,

    ROUND(SUM(sales_amount - total_cost), 2)
        AS TotalProfit,

    ROUND(
        100.0 * SUM(sales_amount - total_cost)
        / NULLIF(SUM(sales_amount), 0),
        2
    ) AS ProfitMarginPercent

FROM sales

GROUP BY customer_city

ORDER BY TotalRevenue DESC;