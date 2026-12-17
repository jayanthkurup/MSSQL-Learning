/* 04-look-first.sql
   Shows:    the rows that would go.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    2:30

   Run the scripts in order, in a test database.
   Everything is in the DupDemo schema.
   Expected results are in the comments. */

WITH Numbered AS
(
    SELECT ContactID, Email, Phone, UpdatedOn,
           ROW_NUMBER() OVER (PARTITION BY Email
                              ORDER BY UpdatedOn DESC, ContactID DESC) AS CopyNo
    FROM DupDemo.Contacts
)
SELECT * FROM Numbered WHERE CopyNo > 1;
-- Expected: three rows: contacts 6, 1 and 2.
GO
