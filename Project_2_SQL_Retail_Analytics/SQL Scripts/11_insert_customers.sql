INSERT INTO customers (
    customer_id,
    customer_name,
    segment,
    customer_city
)
SELECT
    TRIM(CustomerID),
    TRIM(CustomerName),
    TRIM(Segment),
    TRIM(CustomerCity)
FROM stg_customers;