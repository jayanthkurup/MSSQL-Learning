/* 02-the-load-fails.sql
   Shows:    the load fails, and names one table, column and value.
   Requires: SQL Server 2019+ or Azure SQL Database / Managed Instance
   Video:    1:28

   Run the scripts in order, in a test database.
   Everything is in the TruncDemo schema.
   Expected results are in the comments. */

INSERT INTO TruncDemo.Customer (CustomerID, Name, City)
SELECT CustomerID, Name, City
FROM TruncDemo.StageCustomer;
-- Expected: Msg 2628: column 'Name', truncated value 'Bartholome' (Msg 8152 before SQL Server 2019 or below compatibility level 150); no rows loaded.
GO
