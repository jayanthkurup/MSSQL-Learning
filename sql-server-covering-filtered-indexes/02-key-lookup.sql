/* 02-key-lookup.sql
   Shows:    an index that knows only the customer.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:51

   Run the scripts in order, in a test database.
   Everything is in the CoverDemo schema.
   Expected results are in the comments. */

SELECT OrderDate, Amount
FROM CoverDemo.Orders
WHERE CustomerID = 42;
-- Expected: 1,000 rows, about 3,076 logical reads: 1,000 key lookups.
GO
