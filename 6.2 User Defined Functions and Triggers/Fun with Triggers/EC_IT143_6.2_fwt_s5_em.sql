
/*
IT 143 - 6.2 User Defined Functions and Triggers
Fun with Triggers - Script 5
Author: Edward Mubaiwa
Date: 4 December 2026

Purpose:
Test whether the AFTER UPDATE trigger automatically
records the date and time a customer record is modified.

The transaction is rolled back to preserve the original data.
*/

USE EC_IT143_DA;
GO

BEGIN TRANSACTION;

UPDATE dbo.t_w3_schools_customers
SET CustomerName = CustomerName
WHERE CustomerID =
(
    SELECT MIN(CustomerID)
    FROM dbo.t_w3_schools_customers
);

SELECT
    CustomerID,
    CustomerName,
    LastModified
FROM dbo.t_w3_schools_customers
WHERE CustomerID =
(
    SELECT MIN(CustomerID)
    FROM dbo.t_w3_schools_customers
);

ROLLBACK TRANSACTION;
GO
