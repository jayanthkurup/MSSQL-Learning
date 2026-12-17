/* 02-types-match-seek.sql
   Shows:    varchar column, varchar variable: an index seek.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:10

   Run the scripts in order, in a test database.
   Everything is in the ConvDemo schema.
   Expected results are in the comments. */

DECLARE @acct varchar(20) = 'AC50000';
SELECT CustomerID, AccountNo
FROM ConvDemo.Customers
WHERE AccountNo = @acct;
-- Expected: 1 row. Plan: Index Seek. Logical reads: 2.
GO
