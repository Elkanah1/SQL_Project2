CREATE VIEW IF NOT EXISTS vw_monthly_sales_performance AS

SELECT
    strftime('%Y-%m', order_date) AS sales_month,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(SUM(sales_amount), 2) AS total_revenue,

    ROUND(SUM(total_cost), 2) AS total_cost,

    ROUND(SUM(sales_amount - total_cost), 2)
        AS total_profit,

    ROUND(
        100.0 * SUM(sales_amount - total_cost)
        / NULLIF(SUM(sales_amount), 0),
        2
    ) AS profit_margin_percent

FROM sales

GROUP BY strftime('%Y-%m', order_date);