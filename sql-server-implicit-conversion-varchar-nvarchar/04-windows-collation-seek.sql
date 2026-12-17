/* 04-windows-collation-seek.sql
   Shows:    the same mismatch on a Windows collation: still a seek.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:18

   Run the scripts in order, in a test database.
   Everything is in the ConvDemo schema.
   Expected results are in the comments. */

DECLARE @acct nvarchar(20) = N'AC50000';
SELECT CustomerID, AccountWin
FROM ConvDemo.Customers
WHERE AccountWin = @acct;
-- Expected: 1 row. Plan: Index Seek on a range. Logical reads: 2.
GO
