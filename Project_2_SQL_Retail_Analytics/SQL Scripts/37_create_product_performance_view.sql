CREATE VIEW IF NOT EXISTS vw_product_performance AS

SELECT
    p.product_id,
    p.product_name,
    p.category,

    SUM(s.quantity) AS units_sold,

    COUNT(DISTINCT s.order_id) AS total_orders,

    ROUND(SUM(s.sales_amount), 2) AS total_revenue,

    ROUND(SUM(s.total_cost), 2) AS total_cost,

    ROUND(
        SUM(s.sales_amount - s.total_cost), 2
    ) AS total_profit,

    ROUND(
        100.0 * SUM(s.sales_amount - s.total_cost)
        / NULLIF(SUM(s.sales_amount), 0),
        2
    ) AS profit_margin_percent

FROM sales AS s

JOIN products AS p
    ON s.product_id = p.product_id

GROUP BY
    p.product_id,
    p.product_name,
    p.category;