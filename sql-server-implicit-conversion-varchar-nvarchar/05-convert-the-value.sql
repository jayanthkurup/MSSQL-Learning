/* 05-convert-the-value.sql
   Shows:    the fix when you can't change the caller.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:53

   Run the scripts in order, in a test database.
   Everything is in the ConvDemo schema.
   Expected results are in the comments. */

DECLARE @acct nvarchar(20) = N'AC50000';
SELECT CustomerID, AccountNo
FROM ConvDemo.Customers
WHERE AccountNo = CONVERT(varchar(20), @acct);
-- Expected: 1 row. Plan: Index Seek. Logical reads: 2.
GO
