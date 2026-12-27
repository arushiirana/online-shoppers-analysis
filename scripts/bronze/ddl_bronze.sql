

/*
=========================================================
BRONZE LAYER - TABLE CREATION
=========================================================
Purpose:
Create the Bronze table to store raw data from the
Online Shoppers Purchasing Intention dataset.

All columns are initially stored as NVARCHAR.
Data type conversions will be performed in the Silver layer.
=========================================================
*/

CREATE TABLE bronze.online_shoppers (
    Administrative NVARCHAR(50),
    Administrative_Duration NVARCHAR(50),
    Informational NVARCHAR(50),
    Informational_Duration NVARCHAR(50),
    ProductRelated NVARCHAR(50),
    ProductRelated_Duration NVARCHAR(50),
    BounceRates NVARCHAR(50),
    ExitRates NVARCHAR(50),
    PageValues NVARCHAR(50),
    SpecialDay NVARCHAR(50),
    Month NVARCHAR(50),
    OperatingSystems NVARCHAR(50),
    Browser NVARCHAR(50),
    Region NVARCHAR(50),
    TrafficType NVARCHAR(50),
    VisitorType NVARCHAR(50),
    Weekend NVARCHAR(50),
    Revenue NVARCHAR(50)
);
GO
