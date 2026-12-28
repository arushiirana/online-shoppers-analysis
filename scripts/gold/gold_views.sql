
-- =====================================================
-- GOLD LAYER: ANALYTICAL VIEWS
-- Database: Online_Shopping_Analysis
-- Source Table: silver.online_shoppers
-- =====================================================

-- 1. Overall Conversion View

CREATE OR ALTER VIEW gold.vw_overall_conversion AS
SELECT
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) AS [Non-Purchase Sessions],

    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate (%)],

    CAST(
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Non-Conversion Rate (%)]

FROM silver.online_shoppers;
GO


-- 2. Visitor Type Conversion View

CREATE OR ALTER VIEW gold.vw_visitor_conversion AS
SELECT
    VisitorType,
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) AS [Non-Purchase Sessions],

    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate (%)],

    CAST(
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Non-Conversion Rate (%)]

FROM silver.online_shoppers
GROUP BY VisitorType;
GO


-- 3. Monthly Conversion View

CREATE OR ALTER VIEW gold.vw_monthly_conversion AS
SELECT
    [Month],
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) AS [Non-Purchase Sessions],

    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate (%)],

    CAST(
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Non-Conversion Rate (%)]

FROM silver.online_shoppers
GROUP BY [Month];
GO


-- 4. Weekend Conversion View

CREATE OR ALTER VIEW gold.vw_weekend_conversion AS
SELECT
    Weekend,
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) AS [Non-Purchase Sessions],

    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate (%)],

    CAST(
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Non-Conversion Rate (%)]

FROM silver.online_shoppers
GROUP BY Weekend;
GO


-- 5. Engagement Analysis View

CREATE OR ALTER VIEW gold.vw_engagement_analysis AS
SELECT
    Revenue,
    COUNT(*) AS [Total Sessions],

    CAST(
        AVG(CAST(Administrative AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS [Avg Administrative Pages],

    CAST(
        AVG(Administrative_Duration)
        AS DECIMAL(10,2)
    ) AS [Avg Administrative Duration],

    CAST(
        AVG(CAST(Informational AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS [Avg Informational Pages],

    CAST(
        AVG(Informational_Duration)
        AS DECIMAL(10,2)
    ) AS [Avg Informational Duration],

    CAST(
        AVG(CAST(ProductRelated AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS [Avg Product Pages],

    CAST(
        AVG(ProductRelated_Duration)
        AS DECIMAL(10,2)
    ) AS [Avg Product Duration]

FROM silver.online_shoppers
GROUP BY Revenue;
GO


-- 6. Traffic Conversion View

CREATE OR ALTER VIEW gold.vw_traffic_conversion AS
SELECT
    TrafficType,
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) AS [Non-Purchase Sessions],

    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate (%)],

    CAST(
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Non-Conversion Rate (%)]

FROM silver.online_shoppers
GROUP BY TrafficType;
GO


-- 7. Technology Conversion View
-- Includes both Operating System and Browser

CREATE OR ALTER VIEW gold.vw_technology_conversion AS

SELECT
    'Operating System' AS [Technology Type],
    OperatingSystems AS [Technology ID],
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) AS [Non-Purchase Sessions],

    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate (%)],

    CAST(
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Non-Conversion Rate (%)]

FROM silver.online_shoppers
GROUP BY OperatingSystems

UNION ALL

SELECT
    'Browser' AS [Technology Type],
    Browser AS [Technology ID],
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) AS [Non-Purchase Sessions],

    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate (%)],

    CAST(
        SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS [Non-Conversion Rate (%)]

FROM silver.online_shoppers
GROUP BY Browser;
GO

-- Verify all seven Gold views

SELECT
    name AS [View Name],
    'Created' AS [Status]
FROM sys.views
WHERE schema_id = SCHEMA_ID('gold')
ORDER BY name;
