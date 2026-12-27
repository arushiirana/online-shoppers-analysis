
/*
=========================================================
BRONZE LAYER - DATA LOADING
=========================================================
Purpose:
Load raw data from the Online Shoppers Purchasing
Intention CSV file into the Bronze table.

Source: online_shoppers_intention.csv
=========================================================
*/

BULK INSERT bronze.online_shoppers
FROM 'C:\Users\ARUSHI\Desktop\Online_Shopping_Analysis\datasets\online_shoppers_intention.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);
GO
