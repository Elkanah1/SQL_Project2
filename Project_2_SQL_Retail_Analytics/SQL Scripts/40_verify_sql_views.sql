SELECT
    name AS ViewName
FROM sqlite_master
WHERE type = 'view'
ORDER BY name;