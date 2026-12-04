/*
IT 143 - 6.2 User Defined Functions and Triggers
Fun with Functions - Script 3
Author: Edward Mubaiwa
Date: 4 December 2026

Purpose:
Extract the first name from ContactName using an ad hoc query.
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    LEFT(
        LTRIM(RTRIM(ContactName)),
        CHARINDEX(' ', LTRIM(RTRIM(ContactName)) + ' ') - 1
    ) AS FirstName
FROM dbo.t_w3_schools_customers;
GO