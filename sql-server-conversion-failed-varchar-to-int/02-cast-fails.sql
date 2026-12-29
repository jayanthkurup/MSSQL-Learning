/* 02-cast-fails.sql
   Shows:    CAST stops at the first value it cannot convert.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    1:21

   Run the scripts in order, in a test database.
   Everything is in the TryDemo schema.
   Expected results are in the comments. */

SELECT OrderID, CAST(Qty AS int) AS Qty
FROM TryDemo.StageOrder;
-- Expected: Rows 1 (5) and 2 (12), then Msg 245: Conversion failed when converting the varchar value 'ten' to data type int.
GO
