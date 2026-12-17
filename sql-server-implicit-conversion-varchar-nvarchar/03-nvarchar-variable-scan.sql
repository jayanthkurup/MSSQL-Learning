/* 03-nvarchar-variable-scan.sql
   Shows:    an nvarchar variable on a SQL collation: an index scan.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:32

   Run the scripts in order, in a test database.
   Everything is in the ConvDemo schema.
   Expected results are in the comments. */

DECLARE @acct nvarchar(20) = N'AC50000';
SELECT CustomerID, AccountNo
FROM ConvDemo.Customers
WHERE AccountNo = @acct;
-- Expected: the same row. Plan: Index Scan, with CONVERT_IMPLICIT on the
-- column. Logical reads: about 262.
GO
