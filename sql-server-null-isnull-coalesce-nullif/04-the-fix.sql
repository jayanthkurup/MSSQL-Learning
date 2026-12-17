/* 04-the-fix.sql
   Shows:    say what should happen to the NULLs: OR Country IS NULL.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:42

   Run the scripts in order, in a test database.
   Everything is in the NullDemo schema.
   Expected results are in the comments. */

SELECT CustomerID, Name, Country
FROM NullDemo.Customers
WHERE Country <> 'UK' OR Country IS NULL
ORDER BY CustomerID;
-- Expected: 3 rows: Bob, Chen and Eve.
GO
