/* 02-count-the-copies.sql
   Shows:    which emails appear more than once.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    1:43

   Run the scripts in order, in a test database.
   Everything is in the DupDemo schema.
   Expected results are in the comments. */

SELECT Email, COUNT(*) AS Copies
FROM DupDemo.Contacts
GROUP BY Email
HAVING COUNT(*) > 1;
-- Expected: ann 3, ben 2.
GO
