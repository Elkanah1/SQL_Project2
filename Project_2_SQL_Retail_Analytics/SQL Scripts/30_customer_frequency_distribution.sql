WITH CustomerOrders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS OrderCount,
        SUM(sales_amount) AS Revenue
    FROM sales
    GROUP BY customer_id
),

FrequencyGroups AS (
    SELECT
        CASE
            WHEN OrderCount = 1 THEN 'One order'
            WHEN OrderCount BETWEEN 2 AND 5 THEN '2-5 orders'
            WHEN OrderCount BETWEEN 6 AND 10 THEN '6-10 orders'
            WHEN OrderCount BETWEEN 11 AND 15 THEN '11-15 orders'
            ELSE '16+ orders'
        END AS PurchaseFrequency,

        OrderCount,
        Revenue

    FROM CustomerOrders
)

SELECT
    PurchaseFrequency,
    COUNT(*) AS TotalCustomers,
    SUM(OrderCount) AS TotalOrders,

    ROUND(AVG(OrderCount), 2)
        AS AverageOrdersPerCustomer,

    ROUND(SUM(Revenue), 2)
        AS TotalRevenue

FROM FrequencyGroups

GROUP BY PurchaseFrequency

ORDER BY MIN(OrderCount);