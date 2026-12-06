SELECT
    'Duplicate customer IDs' AS CheckName,
    COUNT(*) AS DuplicateGroups
FROM (
    SELECT CustomerID
    FROM stg_customers
    GROUP BY CustomerID
    HAVING COUNT(*) > 1
)

UNION ALL

SELECT
    'Duplicate product IDs',
    COUNT(*)
FROM (
    SELECT ProductID
    FROM stg_products
    GROUP BY ProductID
    HAVING COUNT(*) > 1
);