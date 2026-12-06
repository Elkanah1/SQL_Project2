INSERT INTO sales (
    order_id,
    order_date,
    customer_id,
    product_id,
    quantity,
    unit_price,
    discount_rate,
    sales_amount,
    total_cost,
    customer_city,
    region
)
SELECT
    TRIM(OrderID),
    date(OrderDate),
    TRIM(CustomerID),
    TRIM(ProductID),
    CAST(Quantity AS INTEGER),
    CAST(UnitPrice AS REAL),
    CAST(DiscountRate AS REAL),
    CAST(SalesAmount AS REAL),
    CAST(TotalCost AS REAL),
    TRIM(CustomerCity),
    TRIM(Region)
FROM stg_sales;