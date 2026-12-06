CREATE VIEW IF NOT EXISTS vw_customer_segment_performance AS

SELECT
    c.segment,

    COUNT(DISTINCT c.customer_id) AS total_customers,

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

FROM customers AS c

JOIN sales AS s
    ON c.customer_id = s.customer_id

GROUP BY c.segment;