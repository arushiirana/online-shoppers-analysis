

/*
=========================================================
SILVER LAYER - TABLE CREATION
=========================================================
Purpose:
Create the Silver table with appropriate data types.
Raw data from Bronze will be cleaned and converted
before being inserted into this table.
=========================================================
*/

CREATE TABLE silver.online_shoppers (
    Administrative INT,
    Administrative_Duration FLOAT,
    Informational INT,
    Informational_Duration FLOAT,
    ProductRelated INT,
    ProductRelated_Duration FLOAT,
    BounceRates FLOAT,
    ExitRates FLOAT,
    PageValues FLOAT,
    SpecialDay FLOAT,
    Month VARCHAR(15),
    OperatingSystems INT,
    Browser INT,
    Region INT,
    TrafficType INT,
    VisitorType VARCHAR(30),
    Weekend BIT,
    Revenue BIT
);
GO
