
-- Load cleaned and deduplicated data from Bronze to Silver

;WITH RankedRows AS
(
    SELECT
        *,
        ROW_NUMBER() OVER
        (
            PARTITION BY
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
            ORDER BY (SELECT NULL)
        ) AS row_num
    FROM bronze.online_shoppers
)

INSERT INTO silver.online_shoppers
(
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
)
SELECT
    TRY_CONVERT(INT, NULLIF(TRIM(Administrative), '')),
    TRY_CONVERT(FLOAT, NULLIF(TRIM(Administrative_Duration), '')),
    TRY_CONVERT(INT, NULLIF(TRIM(Informational), '')),
    TRY_CONVERT(FLOAT, NULLIF(TRIM(Informational_Duration), '')),
    TRY_CONVERT(INT, NULLIF(TRIM(ProductRelated), '')),
    TRY_CONVERT(FLOAT, NULLIF(TRIM(ProductRelated_Duration), '')),
    TRY_CONVERT(FLOAT, NULLIF(TRIM(BounceRates), '')),
    TRY_CONVERT(FLOAT, NULLIF(TRIM(ExitRates), '')),
    TRY_CONVERT(FLOAT, NULLIF(TRIM(PageValues), '')),
    TRY_CONVERT(FLOAT, NULLIF(TRIM(SpecialDay), '')),
    NULLIF(TRIM(Month), ''),
    TRY_CONVERT(INT, NULLIF(TRIM(OperatingSystems), '')),
    TRY_CONVERT(INT, NULLIF(TRIM(Browser), '')),
    TRY_CONVERT(INT, NULLIF(TRIM(Region), '')),
    TRY_CONVERT(INT, NULLIF(TRIM(TrafficType), '')),
    NULLIF(TRIM(VisitorType), ''),
    TRY_CONVERT(BIT, NULLIF(TRIM(Weekend), '')),
    TRY_CONVERT(BIT, NULLIF(TRIM(Revenue), ''))
FROM RankedRows
WHERE row_num = 1;
