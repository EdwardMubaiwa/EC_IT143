/*
    Student: Edward Mubaiwa
    Assignment: 6.3 Performance Analysis
    Database: AdventureWorks2022
    Purpose:
    1. Analyse query performance using execution plans.
    2. Identify missing index recommendations.
    3. Create indexes to improve query performance.
    4. Compare execution plans after indexing.

*/

USE AdventureWorks2022;
GO

/* =========================================
   QUERY 1: PERSON.ADDRESS
   Search for addresses in Bothell
   ========================================= */

SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

SELECT
    AddressID,
    AddressLine1,
    City,
    PostalCode
FROM Person.Address
WHERE City = N'Bothell';
GO

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO

/* Create the City index if it does not exist */

IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Address_City'
      AND object_id = OBJECT_ID('Person.Address')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Address_City
    ON Person.Address (City);
END;
GO

/* Run Query 1 again after indexing */

SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

SELECT
    AddressID,
    AddressLine1,
    City,
    PostalCode
FROM Person.Address
WHERE City = N'Bothell';
GO

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO


/* =========================================
   QUERY 2: PERSON.PERSON
   Search for people named Ken
   ========================================= */

SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

SELECT
    BusinessEntityID,
    FirstName,
    LastName
FROM Person.Person
WHERE FirstName = N'Ken';
GO

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO

/* Create the FirstName index if it does not exist */

IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Person_FirstName'
      AND object_id = OBJECT_ID('Person.Person')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Person_FirstName
    ON Person.Person (FirstName);
END;
GO

/* Run Query 2 again after indexing */

SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

SELECT
    BusinessEntityID,
    FirstName,
    LastName
FROM Person.Person
WHERE FirstName = N'Ken';
GO

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO


/* =========================================
   VERIFY BOTH INDEXES
   ========================================= */

SELECT
    OBJECT_SCHEMA_NAME(object_id) AS SchemaName,
    OBJECT_NAME(object_id) AS TableName,
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE name IN (
    'IX_Address_City',
    'IX_Person_FirstName'
);
GO