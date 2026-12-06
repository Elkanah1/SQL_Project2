SELECT 'OrderID' AS FieldName,
       SUM(CASE WHEN OrderID IS NULL OR TRIM(OrderID) = ''
           THEN 1 ELSE 0 END) AS MissingCount
FROM stg_sales

UNION ALL

SELECT 'OrderDate',
       SUM(CASE WHEN OrderDate IS NULL OR TRIM(OrderDate) = ''
           THEN 1 ELSE 0 END)
FROM stg_sales

UNION ALL

SELECT 'CustomerID',
       SUM(CASE WHEN CustomerID IS NULL OR TRIM(CustomerID) = ''
           THEN 1 ELSE 0 END)
FROM stg_sales

UNION ALL

SELECT 'ProductID',
       SUM(CASE WHEN ProductID IS NULL OR TRIM(ProductID) = ''
           THEN 1 ELSE 0 END)
FROM stg_sales

UNION ALL

SELECT 'Quantity',
       SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END)
FROM stg_sales

UNION ALL

SELECT 'UnitPrice',
       SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END)
FROM stg_sales

UNION ALL

SELECT 'DiscountRate',
       SUM(CASE WHEN DiscountRate IS NULL THEN 1 ELSE 0 END)
FROM stg_sales

UNION ALL

SELECT 'SalesAmount',
       SUM(CASE WHEN SalesAmount IS NULL THEN 1 ELSE 0 END)
FROM stg_sales

UNION ALL

SELECT 'TotalCost',
       SUM(CASE WHEN TotalCost IS NULL THEN 1 ELSE 0 END)
FROM stg_sales

UNION ALL

SELECT 'CustomerCity',
       SUM(CASE WHEN CustomerCity IS NULL OR TRIM(CustomerCity) = ''
           THEN 1 ELSE 0 END)
FROM stg_sales

UNION ALL

SELECT 'Region',
       SUM(CASE WHEN Region IS NULL OR TRIM(Region) = ''
           THEN 1 ELSE 0 END)
FROM stg_sales;