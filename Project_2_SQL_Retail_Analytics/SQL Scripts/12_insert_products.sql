INSERT INTO products (
    product_id,
    product_name,
    category,
    unit_price,
    unit_cost
)
SELECT
    TRIM(ProductID),
    TRIM(ProductName),
    TRIM(Category),
    CAST(UnitPrice AS REAL),
    CAST(UnitCost AS REAL)
FROM stg_products;