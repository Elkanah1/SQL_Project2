SELECT 'Sales' AS TableName,
       COUNT(*) AS TotalRecords
FROM stg_sales

UNION ALL

SELECT 'Products', COUNT(*)
FROM stg_products

UNION ALL

SELECT 'Customers', COUNT(*)
FROM stg_customers

UNION ALL

SELECT 'Targets', COUNT(*)
FROM stg_targets;