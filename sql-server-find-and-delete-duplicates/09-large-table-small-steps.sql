/* 09-large-table-small-steps.sql
   Shows:    what the video names for a very large table: an index on the PARTITION BY
             and ORDER BY columns, so numbering the copies needs no big Sort, and the
             delete in small steps, each one its own short transaction.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:19

   Run it after 01 and before 08-cleanup, in a test database.
   Everything is in the DupDemo schema. This script makes its own bigger table,
   and drops it at the end. Expected results are in the comments. */

-- 30,000 email addresses, each one three times: 90,000 rows.
DROP TABLE IF EXISTS DupDemo.BigContacts;
CREATE TABLE DupDemo.BigContacts
(
    ContactID int IDENTITY NOT NULL PRIMARY KEY,
    Email     varchar(50) NOT NULL,
    UpdatedOn date NOT NULL
);
INSERT INTO DupDemo.BigContacts (Email, UpdatedOn)
SELECT CONCAT('person', n % 30000, '@example.com'), DATEADD(day, n % 365, '2025-01-01')
FROM (SELECT TOP (90000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
      FROM sys.all_columns AS a CROSS JOIN sys.all_columns AS b) AS t;

-- The index has the window's PARTITION BY and ORDER BY columns, in that order.
CREATE INDEX IX_BigContacts_Email ON DupDemo.BigContacts (Email, UpdatedOn DESC, ContactID DESC);
GO

-- Delete the copies 10,000 rows at a time, until a step deletes nothing.
DECLARE @rows int = 1, @step int = 0;
WHILE @rows > 0
BEGIN
    WITH Numbered AS
    (
        SELECT ROW_NUMBER() OVER (PARTITION BY Email
                                  ORDER BY UpdatedOn DESC, ContactID DESC) AS CopyNo
        FROM DupDemo.BigContacts
    )
    DELETE TOP (10000) FROM Numbered WHERE CopyNo > 1;
    SET @rows = @@ROWCOUNT;
    SET @step += 1;
    PRINT CONCAT('Step ', @step, ': ', @rows, ' rows deleted');
END;
-- Expected in Messages: steps 1 to 6 delete 10,000 rows each, step 7 deletes 0.

SELECT COUNT(*) AS RowsLeft, COUNT(DISTINCT Email) AS Emails FROM DupDemo.BigContacts;
-- Expected: 30000 | 30000, one row for each email.
DROP TABLE DupDemo.BigContacts;
GO
