PRAGMA foreign_keys = ON;

CREATE TABLE customers (
    customer_id TEXT PRIMARY KEY NOT NULL,
    customer_name TEXT NOT NULL,
    segment TEXT NOT NULL,
    customer_city TEXT NOT NULL
);

CREATE TABLE products (
    product_id TEXT PRIMARY KEY NOT NULL,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    unit_price REAL NOT NULL CHECK (unit_price > 0),
    unit_cost REAL NOT NULL
        CHECK (unit_cost >= 0 AND unit_cost <= unit_price)
);

CREATE TABLE sales (
    order_id TEXT PRIMARY KEY NOT NULL,
    order_date TEXT NOT NULL,
    customer_id TEXT NOT NULL,
    product_id TEXT NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price REAL NOT NULL CHECK (unit_price > 0),
    discount_rate REAL NOT NULL
        CHECK (discount_rate BETWEEN 0 AND 0.20),
    sales_amount REAL NOT NULL CHECK (sales_amount >= 0),
    total_cost REAL NOT NULL CHECK (total_cost >= 0),
    customer_city TEXT NOT NULL,
    region TEXT NOT NULL,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

CREATE TABLE targets (
    month_start TEXT NOT NULL,
    region TEXT NOT NULL,
    sales_target REAL NOT NULL CHECK (sales_target > 0),

    PRIMARY KEY (month_start, region)
);