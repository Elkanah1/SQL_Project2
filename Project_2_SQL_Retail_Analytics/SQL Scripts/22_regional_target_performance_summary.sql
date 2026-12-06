WITH MonthlyPerformance AS (
    SELECT
        t.month_start,
        t.region,
        t.sales_target,
        COALESCE(SUM(s.sales_amount), 0) AS actual_revenue

    FROM targets AS t

    LEFT JOIN sales AS s
        ON s.region = t.region
        AND strftime('%Y-%m-01', s.order_date) = t.month_start

    GROUP BY
        t.month_start,
        t.region,
        t.sales_target
)

SELECT
    region,

    ROUND(SUM(sales_target), 2)
        AS AnnualTarget,

    ROUND(SUM(actual_revenue), 2)
        AS AnnualRevenue,

    ROUND(SUM(actual_revenue - sales_target), 2)
        AS RevenueVariance,

    ROUND(
        100.0 * SUM(actual_revenue)
        / NULLIF(SUM(sales_target), 0),
        2
    ) AS TargetAchievementPercent,

    SUM(
        CASE WHEN actual_revenue >= sales_target
        THEN 1 ELSE 0 END
    ) AS MonthsTargetMet

FROM MonthlyPerformance

GROUP BY region

ORDER BY TargetAchievementPercent DESC;