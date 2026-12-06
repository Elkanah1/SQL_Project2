SELECT 'CustomerID' AS FieldName,
       SUM(CASE WHEN CustomerID IS NULL OR TRIM(CustomerID) = ''
           THEN 1 ELSE 0 END) AS MissingCount
FROM stg_customers

UNION ALL

SELECT 'CustomerName',
       SUM(CASE WHEN CustomerName IS NULL OR TRIM(CustomerName) = ''
           THEN 1 ELSE 0 END)
FROM stg_customers

UNION ALL

SELECT 'Segment',
       SUM(CASE WHEN Segment IS NULL OR TRIM(Segment) = ''
           THEN 1 ELSE 0 END)
FROM stg_customers

UNION ALL

SELECT 'CustomerCity',
       SUM(CASE WHEN CustomerCity IS NULL OR TRIM(CustomerCity) = ''
           THEN 1 ELSE 0 END)
FROM stg_customers

UNION ALL

SELECT 'ProductID',
       SUM(CASE WHEN ProductID IS NULL OR TRIM(ProductID) = ''
           THEN 1 ELSE 0 END)
FROM stg_products

UNION ALL

SELECT 'ProductName',
       SUM(CASE WHEN ProductName IS NULL OR TRIM(ProductName) = ''
           THEN 1 ELSE 0 END)
FROM stg_products

UNION ALL

SELECT 'Category',
       SUM(CASE WHEN Category IS NULL OR TRIM(Category) = ''
           THEN 1 ELSE 0 END)
FROM stg_products

UNION ALL

SELECT 'UnitPrice',
       SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END)
FROM stg_products

UNION ALL

SELECT 'UnitCost',
       SUM(CASE WHEN UnitCost IS NULL THEN 1 ELSE 0 END)
FROM stg_products;