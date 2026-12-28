
-- ============================================================
-- GOLD LAYER QUALITY CHECKS
-- Project: Online Shopping Behaviour & Conversion Analysis
-- Purpose: Validate Gold views, calculations, and consistency
--          against the Silver layer.
-- ============================================================


-- ============================================================
-- 1. VERIFY ALL EXPECTED GOLD VIEWS EXIST
-- ============================================================

WITH ExpectedViews AS
(
    SELECT ViewName
    FROM (VALUES
        ('vw_overall_conversion'),
        ('vw_visitor_conversion'),
        ('vw_monthly_conversion'),
        ('vw_weekend_conversion'),
        ('vw_engagement_analysis'),
        ('vw_traffic_conversion'),
        ('vw_technology_conversion')
    ) AS V(ViewName)
)
SELECT
    E.ViewName AS [Expected View],
    CASE
        WHEN V.object_id IS NOT NULL THEN 'EXISTS'
        ELSE 'MISSING'
    END AS [View Status]
FROM ExpectedViews E
LEFT JOIN sys.views V
    ON E.ViewName = V.name
   AND V.schema_id = SCHEMA_ID('gold')
ORDER BY E.ViewName;


-- ============================================================
-- 2. VERIFY ROW COUNT OF EACH GOLD VIEW
-- ============================================================

DECLARE @sql NVARCHAR(MAX);

SELECT @sql = STRING_AGG(
    CAST(
        'SELECT ''' + REPLACE(V.name, '''', '''''') +
        ''' AS [View Name], COUNT(*) AS [Row Count]
         FROM gold.' + QUOTENAME(V.name)
        AS NVARCHAR(MAX)),
    ' UNION ALL '
)
FROM sys.views AS V
WHERE V.schema_id = SCHEMA_ID('gold');

IF @sql IS NOT NULL
BEGIN
    SET @sql = @sql + ' ORDER BY [View Name];';
    EXEC sp_executesql @sql;
END
ELSE
BEGIN
    PRINT 'No Gold views found.';
END;


-- ============================================================
-- 3. NULL VALUE CHECKS
-- ============================================================

-- 3.1 Overall Conversion

SELECT *
FROM gold.vw_overall_conversion
WHERE [Total Sessions] IS NULL
   OR [Purchase Sessions] IS NULL
   OR [Non-Purchase Sessions] IS NULL
   OR [Conversion Rate (%)] IS NULL
   OR [Non-Conversion Rate (%)] IS NULL;


-- 3.2 Visitor Conversion

SELECT *
FROM gold.vw_visitor_conversion
WHERE [VisitorType] IS NULL
   OR [Total Sessions] IS NULL
   OR [Purchase Sessions] IS NULL
   OR [Non-Purchase Sessions] IS NULL
   OR [Conversion Rate (%)] IS NULL
   OR [Non-Conversion Rate (%)] IS NULL;


-- 3.3 Monthly Conversion

SELECT *
FROM gold.vw_monthly_conversion
WHERE [Month] IS NULL
   OR [Total Sessions] IS NULL
   OR [Purchase Sessions] IS NULL
   OR [Non-Purchase Sessions] IS NULL
   OR [Conversion Rate (%)] IS NULL
   OR [Non-Conversion Rate (%)] IS NULL;


-- 3.4 Weekend Conversion

SELECT *
FROM gold.vw_weekend_conversion
WHERE [Weekend] IS NULL
   OR [Total Sessions] IS NULL
   OR [Purchase Sessions] IS NULL
   OR [Non-Purchase Sessions] IS NULL
   OR [Conversion Rate (%)] IS NULL
   OR [Non-Conversion Rate (%)] IS NULL;


-- 3.5 Engagement Analysis

SELECT *
FROM gold.vw_engagement_analysis
WHERE [Revenue] IS NULL
   OR [Total Sessions] IS NULL
   OR [Avg Administrative Pages] IS NULL
   OR [Avg Administrative Duration] IS NULL
   OR [Avg Informational Pages] IS NULL
   OR [Avg Informational Duration] IS NULL
   OR [Avg Product Pages] IS NULL
   OR [Avg Product Duration] IS NULL;


-- 3.6 Traffic Conversion

SELECT *
FROM gold.vw_traffic_conversion
WHERE [TrafficType] IS NULL
   OR [Total Sessions] IS NULL
   OR [Purchase Sessions] IS NULL
   OR [Non-Purchase Sessions] IS NULL
   OR [Conversion Rate (%)] IS NULL
   OR [Non-Conversion Rate (%)] IS NULL;


-- 3.7 Technology Conversion

SELECT *
FROM gold.vw_technology_conversion
WHERE [Technology Type] IS NULL
   OR [Technology ID] IS NULL
   OR [Total Sessions] IS NULL
   OR [Purchase Sessions] IS NULL
   OR [Non-Purchase Sessions] IS NULL
   OR [Conversion Rate (%)] IS NULL
   OR [Non-Conversion Rate (%)] IS NULL;


-- ============================================================
-- 4. CONVERSION RATE VALIDATION
-- Check rate ranges, rate totals, and calculated accuracy.
-- ============================================================

-- 4.1 Overall Conversion

SELECT *
FROM gold.vw_overall_conversion
WHERE [Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR [Non-Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR ABS(
        [Conversion Rate (%)] +
        [Non-Conversion Rate (%)] - 100
      ) > 0.01
   OR ABS(
        [Conversion Rate (%)] -
        (100.0 * [Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01
   OR ABS(
        [Non-Conversion Rate (%)] -
        (100.0 * [Non-Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01;


-- 4.2 Visitor Conversion

SELECT *
FROM gold.vw_visitor_conversion
WHERE [Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR [Non-Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR ABS(
        [Conversion Rate (%)] +
        [Non-Conversion Rate (%)] - 100
      ) > 0.01
   OR ABS(
        [Conversion Rate (%)] -
        (100.0 * [Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01
   OR ABS(
        [Non-Conversion Rate (%)] -
        (100.0 * [Non-Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01;


-- 4.3 Monthly Conversion

SELECT *
FROM gold.vw_monthly_conversion
WHERE [Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR [Non-Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR ABS(
        [Conversion Rate (%)] +
        [Non-Conversion Rate (%)] - 100
      ) > 0.01
   OR ABS(
        [Conversion Rate (%)] -
        (100.0 * [Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01
   OR ABS(
        [Non-Conversion Rate (%)] -
        (100.0 * [Non-Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01;


-- 4.4 Weekend Conversion

SELECT *
FROM gold.vw_weekend_conversion
WHERE [Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR [Non-Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR ABS(
        [Conversion Rate (%)] +
        [Non-Conversion Rate (%)] - 100
      ) > 0.01
   OR ABS(
        [Conversion Rate (%)] -
        (100.0 * [Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01
   OR ABS(
        [Non-Conversion Rate (%)] -
        (100.0 * [Non-Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01;


-- 4.5 Traffic Conversion

SELECT *
FROM gold.vw_traffic_conversion
WHERE [Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR [Non-Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR ABS(
        [Conversion Rate (%)] +
        [Non-Conversion Rate (%)] - 100
      ) > 0.01
   OR ABS(
        [Conversion Rate (%)] -
        (100.0 * [Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01
   OR ABS(
        [Non-Conversion Rate (%)] -
        (100.0 * [Non-Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01;


-- 4.6 Technology Conversion

SELECT *
FROM gold.vw_technology_conversion
WHERE [Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR [Non-Conversion Rate (%)] NOT BETWEEN 0 AND 100
   OR ABS(
        [Conversion Rate (%)] +
        [Non-Conversion Rate (%)] - 100
      ) > 0.01
   OR ABS(
        [Conversion Rate (%)] -
        (100.0 * [Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01
   OR ABS(
        [Non-Conversion Rate (%)] -
        (100.0 * [Non-Purchase Sessions] /
         NULLIF([Total Sessions], 0))
      ) > 0.01;


-- ============================================================
-- 5. SILVER-TO-GOLD RECONCILIATION
-- Verify Gold aggregations against Silver source data.
-- ============================================================


-- 5.1 Overall Conversion Reconciliation

WITH SilverData AS
(
    SELECT
        COUNT(*) AS [Total Sessions],
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END)
            AS [Purchase Sessions],
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END)
            AS [Non-Purchase Sessions]
    FROM silver.online_shoppers
)
SELECT
    S.[Total Sessions] AS [Silver Sessions],
    G.[Total Sessions] AS [Gold Sessions],
    S.[Purchase Sessions] AS [Silver Purchases],
    G.[Purchase Sessions] AS [Gold Purchases],
    S.[Non-Purchase Sessions] AS [Silver Non-Purchases],
    G.[Non-Purchase Sessions] AS [Gold Non-Purchases],
    CASE
        WHEN G.[Total Sessions] IS NULL
            THEN 'MISMATCH'
        WHEN S.[Total Sessions] = G.[Total Sessions]
         AND S.[Purchase Sessions] = G.[Purchase Sessions]
         AND S.[Non-Purchase Sessions] = G.[Non-Purchase Sessions]
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Reconciliation Status]
FROM SilverData S
CROSS JOIN gold.vw_overall_conversion G;


-- 5.2 Visitor Conversion Reconciliation

WITH SilverData AS
(
    SELECT
        VisitorType,
        COUNT(*) AS [Total Sessions],
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END)
            AS [Purchase Sessions],
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END)
            AS [Non-Purchase Sessions]
    FROM silver.online_shoppers
    GROUP BY VisitorType
)
SELECT
    COALESCE(S.VisitorType, G.VisitorType) AS [VisitorType],
    S.[Total Sessions] AS [Silver Sessions],
    G.[Total Sessions] AS [Gold Sessions],
    S.[Purchase Sessions] AS [Silver Purchases],
    G.[Purchase Sessions] AS [Gold Purchases],
    S.[Non-Purchase Sessions] AS [Silver Non-Purchases],
    G.[Non-Purchase Sessions] AS [Gold Non-Purchases],
    CASE
        WHEN S.VisitorType IS NULL OR G.VisitorType IS NULL
            THEN 'MISMATCH'
        WHEN S.[Total Sessions] = G.[Total Sessions]
         AND S.[Purchase Sessions] = G.[Purchase Sessions]
         AND S.[Non-Purchase Sessions] = G.[Non-Purchase Sessions]
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Reconciliation Status]
FROM SilverData S
FULL OUTER JOIN gold.vw_visitor_conversion G
    ON S.VisitorType = G.VisitorType
ORDER BY [VisitorType];


-- 5.3 Monthly Conversion Reconciliation

WITH SilverData AS
(
    SELECT
        [Month],
        COUNT(*) AS [Total Sessions],
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END)
            AS [Purchase Sessions],
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END)
            AS [Non-Purchase Sessions]
    FROM silver.online_shoppers
    GROUP BY [Month]
)
SELECT
    COALESCE(S.[Month], G.[Month]) AS [Month],
    S.[Total Sessions] AS [Silver Sessions],
    G.[Total Sessions] AS [Gold Sessions],
    S.[Purchase Sessions] AS [Silver Purchases],
    G.[Purchase Sessions] AS [Gold Purchases],
    S.[Non-Purchase Sessions] AS [Silver Non-Purchases],
    G.[Non-Purchase Sessions] AS [Gold Non-Purchases],
    CASE
        WHEN S.[Month] IS NULL OR G.[Month] IS NULL
            THEN 'MISMATCH'
        WHEN S.[Total Sessions] = G.[Total Sessions]
         AND S.[Purchase Sessions] = G.[Purchase Sessions]
         AND S.[Non-Purchase Sessions] = G.[Non-Purchase Sessions]
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Reconciliation Status]
FROM SilverData S
FULL OUTER JOIN gold.vw_monthly_conversion G
    ON S.[Month] = G.[Month]
ORDER BY
    CASE LEFT(COALESCE(S.[Month], G.[Month]), 3)
        WHEN 'Jan' THEN 1
        WHEN 'Feb' THEN 2
        WHEN 'Mar' THEN 3
        WHEN 'Apr' THEN 4
        WHEN 'May' THEN 5
        WHEN 'Jun' THEN 6
        WHEN 'Jul' THEN 7
        WHEN 'Aug' THEN 8
        WHEN 'Sep' THEN 9
        WHEN 'Oct' THEN 10
        WHEN 'Nov' THEN 11
        WHEN 'Dec' THEN 12
    END;


-- 5.4 Weekend Conversion Reconciliation

WITH SilverData AS
(
    SELECT
        Weekend,
        COUNT(*) AS [Total Sessions],
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END)
            AS [Purchase Sessions],
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END)
            AS [Non-Purchase Sessions]
    FROM silver.online_shoppers
    GROUP BY Weekend
)
SELECT
    COALESCE(S.Weekend, G.Weekend) AS [Weekend],
    S.[Total Sessions] AS [Silver Sessions],
    G.[Total Sessions] AS [Gold Sessions],
    S.[Purchase Sessions] AS [Silver Purchases],
    G.[Purchase Sessions] AS [Gold Purchases],
    S.[Non-Purchase Sessions] AS [Silver Non-Purchases],
    G.[Non-Purchase Sessions] AS [Gold Non-Purchases],
    CASE
        WHEN S.Weekend IS NULL OR G.Weekend IS NULL
            THEN 'MISMATCH'
        WHEN S.[Total Sessions] = G.[Total Sessions]
         AND S.[Purchase Sessions] = G.[Purchase Sessions]
         AND S.[Non-Purchase Sessions] = G.[Non-Purchase Sessions]
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Reconciliation Status]
FROM SilverData S
FULL OUTER JOIN gold.vw_weekend_conversion G
    ON S.Weekend = G.Weekend;


-- 5.5 Engagement Analysis Reconciliation

WITH SilverData AS
(
    SELECT
        Revenue,
        COUNT(*) AS [Total Sessions],
        CAST(AVG(CAST(Administrative AS DECIMAL(10,2)))
            AS DECIMAL(10,2)) AS [Avg Administrative Pages],
        CAST(AVG(Administrative_Duration)
            AS DECIMAL(10,2)) AS [Avg Administrative Duration],
        CAST(AVG(CAST(Informational AS DECIMAL(10,2)))
            AS DECIMAL(10,2)) AS [Avg Informational Pages],
        CAST(AVG(Informational_Duration)
            AS DECIMAL(10,2)) AS [Avg Informational Duration],
        CAST(AVG(CAST(ProductRelated AS DECIMAL(10,2)))
            AS DECIMAL(10,2)) AS [Avg Product Pages],
        CAST(AVG(ProductRelated_Duration)
            AS DECIMAL(10,2)) AS [Avg Product Duration]
    FROM silver.online_shoppers
    GROUP BY Revenue
)
SELECT
    COALESCE(S.Revenue, G.Revenue) AS [Revenue],

    CASE
        WHEN S.Revenue IS NULL OR G.Revenue IS NULL
            THEN 'MISMATCH'
        WHEN S.[Total Sessions] = G.[Total Sessions]
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Session Status],

    CASE
        WHEN ABS(S.[Avg Administrative Pages] -
                 G.[Avg Administrative Pages]) <= 0.01
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Admin Pages Status],

    CASE
        WHEN ABS(S.[Avg Administrative Duration] -
                 G.[Avg Administrative Duration]) <= 0.01
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Admin Duration Status],

    CASE
        WHEN ABS(S.[Avg Informational Pages] -
                 G.[Avg Informational Pages]) <= 0.01
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Info Pages Status],

    CASE
        WHEN ABS(S.[Avg Informational Duration] -
                 G.[Avg Informational Duration]) <= 0.01
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Info Duration Status],

    CASE
        WHEN ABS(S.[Avg Product Pages] -
                 G.[Avg Product Pages]) <= 0.01
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Product Pages Status],

    CASE
        WHEN ABS(S.[Avg Product Duration] -
                 G.[Avg Product Duration]) <= 0.01
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Product Duration Status]

FROM SilverData S
FULL OUTER JOIN gold.vw_engagement_analysis G
    ON S.Revenue = G.Revenue;


-- 5.6 Traffic Conversion Reconciliation

WITH SilverData AS
(
    SELECT
        TrafficType,
        COUNT(*) AS [Total Sessions],
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END)
            AS [Purchase Sessions],
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END)
            AS [Non-Purchase Sessions]
    FROM silver.online_shoppers
    GROUP BY TrafficType
)
SELECT
    COALESCE(S.TrafficType, G.TrafficType) AS [TrafficType],
    S.[Total Sessions] AS [Silver Sessions],
    G.[Total Sessions] AS [Gold Sessions],
    S.[Purchase Sessions] AS [Silver Purchases],
    G.[Purchase Sessions] AS [Gold Purchases],
    S.[Non-Purchase Sessions] AS [Silver Non-Purchases],
    G.[Non-Purchase Sessions] AS [Gold Non-Purchases],
    CASE
        WHEN S.TrafficType IS NULL OR G.TrafficType IS NULL
            THEN 'MISMATCH'
        WHEN S.[Total Sessions] = G.[Total Sessions]
         AND S.[Purchase Sessions] = G.[Purchase Sessions]
         AND S.[Non-Purchase Sessions] = G.[Non-Purchase Sessions]
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Reconciliation Status]
FROM SilverData S
FULL OUTER JOIN gold.vw_traffic_conversion G
    ON S.TrafficType = G.TrafficType
ORDER BY [TrafficType];


-- 5.7 Technology Conversion Reconciliation

WITH SilverData AS
(
    SELECT
        'Operating System' AS [Technology Type],
        OperatingSystems AS [Technology ID],
        COUNT(*) AS [Total Sessions],
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END)
            AS [Purchase Sessions],
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END)
            AS [Non-Purchase Sessions]
    FROM silver.online_shoppers
    GROUP BY OperatingSystems

    UNION ALL

    SELECT
        'Browser' AS [Technology Type],
        Browser AS [Technology ID],
        COUNT(*) AS [Total Sessions],
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END)
            AS [Purchase Sessions],
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END)
            AS [Non-Purchase Sessions]
    FROM silver.online_shoppers
    GROUP BY Browser
)
SELECT
    COALESCE(S.[Technology Type], G.[Technology Type])
        AS [Technology Type],
    COALESCE(S.[Technology ID], G.[Technology ID])
        AS [Technology ID],
    S.[Total Sessions] AS [Silver Sessions],
    G.[Total Sessions] AS [Gold Sessions],
    S.[Purchase Sessions] AS [Silver Purchases],
    G.[Purchase Sessions] AS [Gold Purchases],
    S.[Non-Purchase Sessions] AS [Silver Non-Purchases],
    G.[Non-Purchase Sessions] AS [Gold Non-Purchases],
    CASE
        WHEN S.[Technology ID] IS NULL
          OR G.[Technology ID] IS NULL
            THEN 'MISMATCH'
        WHEN S.[Total Sessions] = G.[Total Sessions]
         AND S.[Purchase Sessions] = G.[Purchase Sessions]
         AND S.[Non-Purchase Sessions] = G.[Non-Purchase Sessions]
            THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS [Reconciliation Status]
FROM SilverData S
FULL OUTER JOIN gold.vw_technology_conversion G
    ON S.[Technology Type] = G.[Technology Type]
   AND S.[Technology ID] = G.[Technology ID]
ORDER BY
    [Technology Type],
    [Technology ID];


-- ============================================================
-- END OF GOLD LAYER QUALITY CHECKS
-- ============================================================
