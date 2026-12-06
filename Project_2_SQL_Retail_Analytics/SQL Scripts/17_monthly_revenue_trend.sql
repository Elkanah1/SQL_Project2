SELECT
    strftime('%Y-%m', order_date) AS SalesMonth,

    COUNT(DISTINCT order_id) AS TotalOrders,

    ROUND(SUM(sales_amount), 2)
        AS MonthlyRevenue,

    ROUND(SUM(sales_amount - total_cost), 2)
        AS MonthlyProfit

FROM sales

GROUP BY strftime('%Y-%m', order_date)

ORDER BY SalesMonth;