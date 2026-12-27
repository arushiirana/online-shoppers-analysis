
-- =============================================
-- SILVER LAYER: DATA QUALITY CHECKS
-- =============================================

-- 1. Check NULL values
SELECT
    SUM(CASE WHEN Administrative IS NULL THEN 1 ELSE 0 END) AS Administrative,
    SUM(CASE WHEN Administrative_Duration IS NULL THEN 1 ELSE 0 END) AS Administrative_Duration,
    SUM(CASE WHEN Informational IS NULL THEN 1 ELSE 0 END) AS Informational,
    SUM(CASE WHEN Informational_Duration IS NULL THEN 1 ELSE 0 END) AS Informational_Duration,
    SUM(CASE WHEN ProductRelated IS NULL THEN 1 ELSE 0 END) AS ProductRelated,
    SUM(CASE WHEN ProductRelated_Duration IS NULL THEN 1 ELSE 0 END) AS ProductRelated_Duration,
    SUM(CASE WHEN BounceRates IS NULL THEN 1 ELSE 0 END) AS BounceRates,
    SUM(CASE WHEN ExitRates IS NULL THEN 1 ELSE 0 END) AS ExitRates,
    SUM(CASE WHEN PageValues IS NULL THEN 1 ELSE 0 END) AS PageValues,
    SUM(CASE WHEN SpecialDay IS NULL THEN 1 ELSE 0 END) AS SpecialDay,
    SUM(CASE WHEN [Month] IS NULL THEN 1 ELSE 0 END) AS [Month],
    SUM(CASE WHEN OperatingSystems IS NULL THEN 1 ELSE 0 END) AS OperatingSystems,
    SUM(CASE WHEN Browser IS NULL THEN 1 ELSE 0 END) AS Browser,
    SUM(CASE WHEN Region IS NULL THEN 1 ELSE 0 END) AS Region,
    SUM(CASE WHEN TrafficType IS NULL THEN 1 ELSE 0 END) AS TrafficType,
    SUM(CASE WHEN VisitorType IS NULL THEN 1 ELSE 0 END) AS VisitorType,
    SUM(CASE WHEN Weekend IS NULL THEN 1 ELSE 0 END) AS Weekend,
    SUM(CASE WHEN Revenue IS NULL THEN 1 ELSE 0 END) AS Revenue
FROM silver.online_shoppers;


-- 2. Check duplicate records
SELECT COUNT(*) AS duplicate_records
FROM (
    SELECT COUNT(*) AS copies
    FROM silver.online_shoppers
    GROUP BY
        Administrative, Administrative_Duration,
        Informational, Informational_Duration,
        ProductRelated, ProductRelated_Duration,
        BounceRates, ExitRates, PageValues, SpecialDay,
        [Month], OperatingSystems, Browser, Region,
        TrafficType, VisitorType, Weekend, Revenue
    HAVING COUNT(*) > 1
) AS T;


-- 3. Validate numerical ranges
SELECT COUNT(*) AS out_of_range
FROM silver.online_shoppers
WHERE
    BounceRates < 0 OR BounceRates > 1
    OR ExitRates < 0 OR ExitRates > 1
    OR SpecialDay < 0 OR SpecialDay > 1;


-- 4. Check negative values
SELECT COUNT(*) AS negative_records
FROM silver.online_shoppers
WHERE
    Administrative < 0
    OR Administrative_Duration < 0
    OR Informational < 0
    OR Informational_Duration < 0
    OR ProductRelated < 0
    OR ProductRelated_Duration < 0;


-- 5. Validate Boolean columns
SELECT DISTINCT
    'Weekend' AS column_name,
    Weekend AS column_value
FROM silver.online_shoppers

UNION ALL

SELECT DISTINCT
    'Revenue',
    Revenue
FROM silver.online_shoppers
ORDER BY column_name, column_value;


-- 6. Validate categorical columns
SELECT
    v.column_name,
    v.category,
    COUNT(*) OVER (PARTITION BY v.column_name) AS unique_categories
FROM silver.online_shoppers AS s
CROSS APPLY (VALUES
    ('Month', CAST(s.[Month] AS VARCHAR(30))),
    ('VisitorType', CAST(s.VisitorType AS VARCHAR(30))),
    ('OperatingSystems', CAST(s.OperatingSystems AS VARCHAR(30))),
    ('Browser', CAST(s.Browser AS VARCHAR(30))),
    ('Region', CAST(s.Region AS VARCHAR(30))),
    ('TrafficType', CAST(s.TrafficType AS VARCHAR(30)))
) AS v(column_name, category)
GROUP BY v.column_name, v.category
ORDER BY v.column_name, v.category;


-- 7. Compare Bronze and Silver row counts
SELECT
    'Bronze' AS layer,
    COUNT(*) AS total_rows
FROM bronze.online_shoppers

UNION ALL

SELECT
    'Silver',
    COUNT(*)
FROM silver.online_shoppers;


-- 8. Check Silver column data types
SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE
    TABLE_SCHEMA = 'silver'
    AND TABLE_NAME = 'online_shoppers'
ORDER BY ORDINAL_POSITION;


-- 9. View Silver data
SELECT *
FROM silver.online_shoppers;
