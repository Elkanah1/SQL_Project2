SELECT
    region,

    COUNT(DISTINCT order_id) AS TotalOrders,

    ROUND(SUM(sales_amount), 2)
        AS TotalRevenue,

    ROUND(SUM(total_cost), 2)
        AS TotalCost,

    ROUND(SUM(sales_amount - total_cost), 2)
        AS TotalProfit,

    ROUND(
        100.0 * SUM(sales_amount - total_cost)
        / NULLIF(SUM(sales_amount), 0),
        2
    ) AS ProfitMarginPercent

FROM sales

GROUP BY region

ORDER BY TotalRevenue DESC;