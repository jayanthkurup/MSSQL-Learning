/* 05-load-good-rows.sql
   Shows:    load the rows that convert, with TRY_CONVERT.
   Requires: SQL Server 2012+ or Azure SQL Database / Managed Instance
   Video:    2:39

   Run the scripts in order, in a test database.
   Everything is in the TryDemo schema.
   Expected results are in the comments. */

INSERT INTO TryDemo.Orders (OrderID, Qty)
SELECT OrderID, TRY_CONVERT(int, Qty)
FROM TryDemo.StageOrder
WHERE TRY_CONVERT(int, Qty) IS NOT NULL;

SELECT OrderID, Qty FROM TryDemo.Orders ORDER BY OrderID;
-- Expected: 1 5; 2 12; 7 0 (the empty string).
GO
