SELECT
    t.month_start,
    t.region,

    t.sales_target,

    ROUND(
        COALESCE(SUM(s.sales_amount), 0),
        2
    ) AS ActualRevenue,

    ROUND(
        COALESCE(SUM(s.sales_amount), 0) - t.sales_target,
        2
    ) AS RevenueVariance,

    ROUND(
        100.0 * COALESCE(SUM(s.sales_amount), 0)
        / NULLIF(t.sales_target, 0),
        2
    ) AS TargetAchievementPercent,

    CASE
        WHEN COALESCE(SUM(s.sales_amount), 0)
             >= t.sales_target
        THEN 'Target Met'
        ELSE 'Below Target'
    END AS TargetStatus

FROM targets AS t

LEFT JOIN sales AS s
    ON s.region = t.region
    AND strftime('%Y-%m-01', s.order_date) = t.month_start

GROUP BY
    t.month_start,
    t.region,
    t.sales_target

ORDER BY
    t.month_start,
    t.region;