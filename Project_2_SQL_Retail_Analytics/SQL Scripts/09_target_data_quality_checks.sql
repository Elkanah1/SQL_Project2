SELECT
    'Missing month' AS CheckName,
    COUNT(*) AS InvalidRecords
FROM stg_targets
WHERE MonthStart IS NULL
   OR TRIM(MonthStart) = ''

UNION ALL

SELECT
    'Missing region',
    COUNT(*)
FROM stg_targets
WHERE Region IS NULL
   OR TRIM(Region) = ''

UNION ALL

SELECT
    'Missing sales target',
    COUNT(*)
FROM stg_targets
WHERE SalesTarget IS NULL

UNION ALL

SELECT
    'Invalid date format',
    COUNT(*)
FROM stg_targets
WHERE date(MonthStart) IS NULL

UNION ALL

SELECT
    'Duplicate month-region combinations',
    COUNT(*)
FROM (
    SELECT MonthStart, Region
    FROM stg_targets
    GROUP BY MonthStart, Region
    HAVING COUNT(*) > 1
)

UNION ALL

SELECT
    'Zero or negative sales targets',
    COUNT(*)
FROM stg_targets
WHERE SalesTarget <= 0;