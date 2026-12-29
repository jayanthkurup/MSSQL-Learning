/* 06-decimal-then-int.sql
   Shows:    3.5 as 3: convert to decimal first, then to int.
   Requires: SQL Server 2012+ or Azure SQL Database / Managed Instance
   Video:    3:34

   Run the scripts in order, in a test database.
   Everything is in the TryDemo schema.
   Expected results are in the comments. */

SELECT OrderID, Qty,
       TRY_CONVERT(int, Qty) AS DirectToInt,
       CONVERT(int, TRY_CONVERT(decimal(10, 2), Qty)) AS DecimalThenInt
FROM TryDemo.StageOrder
WHERE OrderID IN (1, 4);
-- Expected: 1 '5' 5 5; 4 '3.5' NULL 3.
GO
