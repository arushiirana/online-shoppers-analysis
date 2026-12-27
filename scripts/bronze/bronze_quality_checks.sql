

/*
=========================================================
BRONZE LAYER - DATA QUALITY CHECKS
=========================================================
Purpose:
Explore raw data and identify potential data quality
issues before processing the Silver layer.
=========================================================
*/

-- =============================================
-- 1. Verify Data Loading
-- =============================================

SELECT COUNT(*) AS total_rows
FROM bronze.online_shoppers;

SELECT TOP 10 *
FROM bronze.online_shoppers;


-- =============================================
-- 2. Inspect Table Structure
-- =============================================

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'bronze'
AND TABLE_NAME = 'online_shoppers';


-- =============================================
-- 3. Check NULL and Empty Values
-- =============================================

-- Check VisitorType

SELECT
    COUNT(*) AS total_rows,
    COUNT(CASE WHEN VisitorType IS NULL THEN 1 END) AS null_count,
    COUNT(CASE WHEN VisitorType = '' THEN 1 END) AS empty_count
FROM bronze.online_shoppers;


-- Check Revenue

SELECT
    COUNT(*) AS total_rows,
    COUNT(CASE WHEN Revenue IS NULL THEN 1 END) AS null_count,
    COUNT(CASE WHEN Revenue = '' THEN 1 END) AS empty_count,
    COUNT(CASE WHEN LTRIM(RTRIM(Revenue)) = '' THEN 1 END) AS spaces_count
FROM bronze.online_shoppers;


-- =============================================
-- 4. Identify Duplicate Records
-- =============================================

-- Check repeated combinations of selected columns

SELECT
    Administrative,
    Month,
    VisitorType,
    Revenue,
    COUNT(*) AS number_of_occurrences
FROM bronze.online_shoppers
GROUP BY
    Administrative,
    Month,
    VisitorType,
    Revenue
HAVING COUNT(*) > 1;


-- Check complete duplicate records (all 18 columns)

SELECT
    Administrative,
    Administrative_Duration,
    Informational,
    Informational_Duration,
    ProductRelated,
    ProductRelated_Duration,
    BounceRates,
    ExitRates,
    PageValues,
    SpecialDay,
    Month,
    OperatingSystems,
    Browser,
    Region,
    TrafficType,
    VisitorType,
    Weekend,
    Revenue,
    COUNT(*) AS number_of_occurrences
FROM bronze.online_shoppers
GROUP BY
    Administrative,
    Administrative_Duration,
    Informational,
    Informational_Duration,
    ProductRelated,
    ProductRelated_Duration,
    BounceRates,
    ExitRates,
    PageValues,
    SpecialDay,
    Month,
    OperatingSystems,
    Browser,
    Region,
    TrafficType,
    VisitorType,
    Weekend,
    Revenue
HAVING COUNT(*) > 1
ORDER BY number_of_occurrences DESC;


-- =============================================
-- 5. Explore Distinct Categorical Values
-- =============================================

SELECT DISTINCT VisitorType
FROM bronze.online_shoppers;

SELECT DISTINCT Month
FROM bronze.online_shoppers
ORDER BY Month ASC;

SELECT DISTINCT Revenue
FROM bronze.online_shoppers;

SELECT DISTINCT Weekend
FROM bronze.online_shoppers;

SELECT DISTINCT OperatingSystems
FROM bronze.online_shoppers;

SELECT DISTINCT Browser
FROM bronze.online_shoppers;

SELECT DISTINCT Region
FROM bronze.online_shoppers;

SELECT DISTINCT TrafficType
FROM bronze.online_shoppers;


-- =============================================
-- 6. Explore Distinct Numeric Values
-- =============================================

SELECT COUNT(DISTINCT Administrative) AS unique_values
FROM bronze.online_shoppers;

SELECT COUNT(DISTINCT Informational) AS unique_values
FROM bronze.online_shoppers;

SELECT COUNT(DISTINCT ProductRelated) AS unique_values
FROM bronze.online_shoppers;

SELECT COUNT(DISTINCT Administrative_Duration) AS unique_values
FROM bronze.online_shoppers;

SELECT COUNT(DISTINCT Informational_Duration) AS unique_values
FROM bronze.online_shoppers;


-- =============================================
-- 7. Final Data Inspection
-- =============================================

SELECT *
FROM bronze.online_shoppers;
