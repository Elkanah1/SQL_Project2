SELECT 'customers' AS TableName, COUNT(*) AS TotalRecords
FROM customers

UNION ALL

SELECT 'products', COUNT(*)
FROM products

UNION ALL

SELECT 'sales', COUNT(*)
FROM sales

UNION ALL

SELECT 'targets', COUNT(*)
FROM targets;