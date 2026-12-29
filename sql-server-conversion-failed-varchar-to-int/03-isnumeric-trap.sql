/* 03-isnumeric-trap.sql
   Shows:    ISNUMERIC says yes to values int will not take.
   Requires: SQL Server 2012+ or Azure SQL Database / Managed Instance
   Video:    1:42

   Run the scripts in order, in a test database.
   Everything is in the TryDemo schema.
   Expected results are in the comments. */

SELECT OrderID, Qty, ISNUMERIC(Qty) AS IsNumericSays,
       TRY_CONVERT(int, Qty) AS AsInt
FROM TryDemo.StageOrder
ORDER BY OrderID;
-- Expected: ISNUMERIC 1 for 5, 12, 3.5, $4, 1e3; TRY_CONVERT gives NULL for ten, 3.5, $4, 1e3 and the NULL row, and 0 for the empty string.
GO
