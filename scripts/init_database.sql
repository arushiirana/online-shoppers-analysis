
-- =============================================
-- DATABASE INITIALIZATION
-- =============================================

-- 1. Create database if it doesn't exist
IF NOT EXISTS (
    SELECT 1
    FROM sys.databases
    WHERE name = 'Online_Shopping_Analysis'
)
BEGIN
    CREATE DATABASE Online_Shopping_Analysis;
END;
GO

-- 2. Switch to project database
USE Online_Shopping_Analysis;
GO

-- 3. Create Bronze schema
IF NOT EXISTS (
    SELECT 1 FROM sys.schemas WHERE name = 'bronze'
)
BEGIN
    EXEC('CREATE SCHEMA bronze');
END;
GO

-- 4. Create Silver schema
IF NOT EXISTS (
    SELECT 1 FROM sys.schemas WHERE name = 'silver'
)
BEGIN
    EXEC('CREATE SCHEMA silver');
END;
GO

-- 5. Create Gold schema
IF NOT EXISTS (
    SELECT 1 FROM sys.schemas WHERE name = 'gold'
)
BEGIN
    EXEC('CREATE SCHEMA gold');
END;
GO
