SELECT
    'Sales with unmatched customer IDs' AS CheckName,
    COUNT(*) AS InvalidRecords
FROM stg_sales AS s
LEFT JOIN stg_customers AS c
    ON s.CustomerID = c.CustomerID
WHERE c.CustomerID IS NULL

UNION ALL

SELECT
    'Sales with unmatched product IDs',
    COUNT(*)
FROM stg_sales AS s
LEFT JOIN stg_products AS p
    ON s.ProductID = p.ProductID
WHERE p.ProductID IS NULL;