SELECT
    OrderID,
    COUNT(*) AS DuplicateCount
FROM stg_sales
GROUP BY OrderID
HAVING COUNT(*) > 1;