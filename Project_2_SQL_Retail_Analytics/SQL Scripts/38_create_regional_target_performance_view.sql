CREATE VIEW IF NOT EXISTS vw_regional_target_performance AS

SELECT
    t.month_start,
    t.region,

    t.sales_target,

    ROUND(
        COALESCE(SUM(s.sales_amount), 0), 2
    ) AS actual_revenue,

    ROUND(
        COALESCE(SUM(s.sales_amount), 0) - t.sales_target,
        2
    ) AS revenue_variance,

    ROUND(
        100.0 * COALESCE(SUM(s.sales_amount), 0)
        / NULLIF(t.sales_target, 0),
        2
    ) AS target_achievement_percent,

    CASE
        WHEN COALESCE(SUM(s.sales_amount), 0) >= t.sales_target
        THEN 'Target Met'
        ELSE 'Below Target'
    END AS target_status

FROM targets AS t

LEFT JOIN sales AS s
    ON s.region = t.region
    AND strftime('%Y-%m-01', s.order_date) = t.month_start

GROUP BY
    t.month_start,
    t.region,
    t.sales_target;