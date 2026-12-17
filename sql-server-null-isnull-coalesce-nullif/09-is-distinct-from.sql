/* 09-is-distinct-from.sql
   Shows:    IS DISTINCT FROM treats NULL as a value.
   Requires: SQL Server 2022+, or Azure SQL Database / Managed Instance
   Video:    6:25

   Run the scripts in order, in a test database.
   Everything is in the NullDemo schema.
   Expected results are in the comments. */

SELECT CustomerID, Name, Country
FROM NullDemo.Customers
WHERE Country IS DISTINCT FROM 'UK'
ORDER BY CustomerID;
-- Expected: 3 rows: Bob, Chen and Eve, the same as 04.
GO
