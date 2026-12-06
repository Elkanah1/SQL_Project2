INSERT INTO targets (
    month_start,
    region,
    sales_target
)
SELECT
    date(MonthStart),
    TRIM(Region),
    CAST(SalesTarget AS REAL)
FROM stg_targets;