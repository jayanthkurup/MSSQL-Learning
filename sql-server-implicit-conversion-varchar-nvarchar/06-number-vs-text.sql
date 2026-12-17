/* 06-number-vs-text.sql
   Shows:    a number against a text column: a scan, then an error.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:24

   Run the scripts in order, in a test database.
   Everything is in the ConvDemo schema.
   Expected results are in the comments. */

SELECT CustomerID, BadgeNo
FROM ConvDemo.Customers
WHERE BadgeNo = 50000;
-- Expected: 1 row, badge 0050000. Plan: Index Scan. Reads: about 262.
GO

SELECT CustomerID, AccountNo
FROM ConvDemo.Customers
WHERE AccountNo = 50000;
-- Expected: an error. Msg 245, Conversion failed when converting the
-- varchar value 'AC1' to data type int.
GO
SET STATISTICS IO OFF;
GO
