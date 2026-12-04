/*
IT 143 - 6.2 User Defined Functions and Triggers
Fun with Functions - Script 5
Author: Edward Mubiawa
Date: 4 December 2026

Purpose:
Create a scalar function that extracts the first name
from a full contact name.
*/

USE EC_IT143_DA;
GO

CREATE OR ALTER FUNCTION dbo.fn_get_first_name
(
    @ContactName VARCHAR(255)
)
RETURNS VARCHAR(255)
AS
BEGIN
    DECLARE @CleanName VARCHAR(255);

    SET @CleanName = LTRIM(RTRIM(@ContactName));

    RETURN
        CASE
            WHEN @CleanName IS NULL OR @CleanName = ''
                THEN NULL
            ELSE LEFT(
                @CleanName,
                CHARINDEX(' ', @CleanName + ' ') - 1
            )
        END;
END;
GO
