/* 04-one-more-column.sql
   Shows:    a column that is not in the index.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    2:54

   Run the scripts in order, in a test database.
   Everything is in the CoverDemo schema.
   Expected results are in the comments. */

SELECT OrderDate, Amount, Status
FROM CoverDemo.Orders
WHERE CustomerID = 42;
-- Expected: about 3,078 logical reads: the lookups are back.
GO
