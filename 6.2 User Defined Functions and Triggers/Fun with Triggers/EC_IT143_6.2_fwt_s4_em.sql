
/*
IT 143 - 6.2 User Defined Functions and Triggers
Fun with Triggers - Script 4
Author: Edward Mubaiwa
Date: 4 December 2026

Purpose:
Create an AFTER UPDATE trigger that automatically
updates LastModified and LastModifiedBy.

The inserted pseudo-table contains the new versions
of the updated records.
*/

USE EC_IT143_DA;
GO

CREATE OR ALTER TRIGGER dbo.trg_customers_last_modified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE c
    SET
        LastModified = SYSDATETIME(),
        LastModifiedBy = SUSER_SNAME()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO
