-- Database: Online_Shopping_Analysis
-- Source: silver.online_shoppers

-- ==================================================
-- 1. Overall Purchase Distribution
-- ==================================================

SELECT 
    CASE 
        WHEN Revenue = 1 THEN 'Purchase'
        ELSE 'No Purchase'
    END AS [Purchase Status],
    COUNT(*) AS [Total Sessions]
FROM silver.online_shoppers
GROUP BY Revenue
ORDER BY Revenue;


-- ==================================================
-- 2. Overall Purchase Conversion
-- ==================================================

SELECT
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    SUM(CASE WHEN Revenue = 0 THEN 1 ELSE 0 END) AS [Non-Purchase Sessions],
    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate]
FROM silver.online_shoppers;


-- ==================================================
-- 3. Visitor Type vs Purchase Conversion
-- ==================================================

SELECT 
    VisitorType,
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate]
FROM silver.online_shoppers
GROUP BY VisitorType
ORDER BY [Conversion Rate] DESC;


-- ==================================================
-- 4. Product Page Engagement
-- ==================================================

SELECT 
    VisitorType,
    Revenue,
    COUNT(*) AS [Total Sessions],
    AVG(CAST(ProductRelated AS DECIMAL(10,2))) AS [Avg Product Pages],
    AVG(ProductRelated_Duration) AS [Avg Product Duration]
FROM silver.online_shoppers
GROUP BY VisitorType, Revenue
ORDER BY VisitorType, Revenue;


-- ==================================================
-- 5. Monthly Purchase Conversion
-- ==================================================

SELECT 
    [Month],
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate]
FROM silver.online_shoppers
GROUP BY [Month]
ORDER BY CASE LEFT([Month], 3)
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


-- ==================================================
-- 6. Weekend vs Weekday Conversion
-- ==================================================

SELECT 
    CASE 
        WHEN Weekend = 1 THEN 'Weekend'
        ELSE 'Weekday'
    END AS [Day Type],
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate]
FROM silver.online_shoppers
GROUP BY Weekend
ORDER BY Weekend DESC;


-- ==================================================
-- 7. Page Engagement vs Purchase Behaviour
-- ==================================================

SELECT 
    Revenue,
    COUNT(*) AS [Total Sessions],
    AVG(CAST(Administrative AS DECIMAL(10,2))) AS [Avg Administrative Pages],
    AVG(Administrative_Duration) AS [Avg Administrative Duration],
    AVG(CAST(Informational AS DECIMAL(10,2))) AS [Avg Informational Pages],
    AVG(Informational_Duration) AS [Avg Informational Duration],
    AVG(CAST(ProductRelated AS DECIMAL(10,2))) AS [Avg Product Pages],
    AVG(ProductRelated_Duration) AS [Avg Product Duration]
FROM silver.online_shoppers
GROUP BY Revenue
ORDER BY Revenue DESC;


-- ==================================================
-- 8. Bounce Rate and Exit Rate vs Purchase Behaviour
-- ==================================================

SELECT 
    Revenue,
    COUNT(*) AS [Total Sessions],
    AVG(BounceRates) AS [Avg Bounce Rate],
    AVG(ExitRates) AS [Avg Exit Rate]
FROM silver.online_shoppers
GROUP BY Revenue
ORDER BY Revenue DESC;


-- ==================================================
-- 9. PageValues vs Purchase Behaviour
-- ==================================================

SELECT 
    Revenue,
    COUNT(*) AS [Total Sessions],
    AVG(PageValues) AS [Avg Page Values]
FROM silver.online_shoppers
GROUP BY Revenue
ORDER BY Revenue DESC;


-- ==================================================
-- 10. Operating System vs Purchase Conversion
-- ==================================================

SELECT 
    OperatingSystems,
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate]
FROM silver.online_shoppers
GROUP BY OperatingSystems
ORDER BY [Conversion Rate] DESC;


-- ==================================================
-- 11. Browser-wise Purchase Conversion
-- ==================================================

SELECT 
    Browser,
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate]
FROM silver.online_shoppers
GROUP BY Browser
ORDER BY [Conversion Rate] DESC;


-- ==================================================
-- 12. Traffic Type-wise Purchase Conversion
-- ==================================================

SELECT 
    TrafficType,
    COUNT(*) AS [Total Sessions],
    SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) AS [Purchase Sessions],
    CAST(
        SUM(CASE WHEN Revenue = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS [Conversion Rate]
FROM silver.online_shoppers
GROUP BY TrafficType
ORDER BY [Conversion Rate] DESC;
