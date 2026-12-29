/* 04-find-bad-rows.sql
   Shows:    find the rows with a value that will not convert.
   Requires: SQL Server 2012+ or Azure SQL Database / Managed Instance
   Video:    2:16

   Run the scripts in order, in a test database.
   Everything is in the TryDemo schema.
   Expected results are in the comments. */

SELECT OrderID, Qty
FROM TryDemo.StageOrder
WHERE Qty IS NOT NULL AND TRY_CONVERT(int, Qty) IS NULL;
-- Expected: 3 ten; 4 3.5; 5 $4; 6 1e3.
GO
