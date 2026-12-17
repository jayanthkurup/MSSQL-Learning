/* 05-delete-in-a-transaction.sql
   Shows:    delete through the CTE, check, commit.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    2:52

   Run the scripts in order, in a test database.
   Everything is in the DupDemo schema.
   Expected results are in the comments. */

BEGIN TRANSACTION;

WITH Numbered AS
(
    SELECT ROW_NUMBER() OVER (PARTITION BY Email
                              ORDER BY UpdatedOn DESC, ContactID DESC) AS CopyNo
    FROM DupDemo.Contacts
)
DELETE FROM Numbered WHERE CopyNo > 1;

SELECT * FROM DupDemo.Contacts;
-- Stop here and look. Then run COMMIT, or ROLLBACK if it is wrong.
COMMIT TRANSACTION;
-- Expected: four rows left: contacts 3, 4, 5 and 7.
GO
