SELECT
    'Zero or negative unit price' AS CheckName,
    COUNT(*) AS RecordCount
FROM stg_products
WHERE UnitPrice <= 0

UNION ALL

SELECT
    'Negative unit cost',
    COUNT(*)
FROM stg_products
WHERE UnitCost < 0

UNION ALL

SELECT
    'Unit cost above selling price (review)',
    COUNT(*)
FROM stg_products
WHERE UnitCost > UnitPrice;