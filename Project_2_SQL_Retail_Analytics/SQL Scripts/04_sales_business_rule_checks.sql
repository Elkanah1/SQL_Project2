SELECT 'Zero or negative quantity' AS CheckName,
       COUNT(*) AS InvalidRecords
FROM stg_sales
WHERE Quantity <= 0

UNION ALL

SELECT 'Negative unit price',
       COUNT(*)
FROM stg_sales
WHERE UnitPrice < 0

UNION ALL

SELECT 'Negative discount rate',
       COUNT(*)
FROM stg_sales
WHERE DiscountRate < 0

UNION ALL

SELECT 'Discount above 20%',
       COUNT(*)
FROM stg_sales
WHERE DiscountRate > 0.20

UNION ALL

SELECT 'Negative sales amount',
       COUNT(*)
FROM stg_sales
WHERE SalesAmount < 0

UNION ALL

SELECT 'Negative total cost',
       COUNT(*)
FROM stg_sales
WHERE TotalCost < 0;