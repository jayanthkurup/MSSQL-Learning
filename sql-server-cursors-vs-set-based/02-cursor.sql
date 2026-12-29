/* 02-cursor.sql
   Shows:    row by row, with the time it takes (slow).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:51

   Run the scripts in order, in a test database.
   Everything is in the LoopDemo schema.
   Expected results are in the comments. */

SET NOCOUNT ON;
DECLARE @start datetime2 = SYSDATETIME(), @id int, @amount int;

DECLARE c CURSOR LOCAL FOR SELECT OrderID, Amount FROM LoopDemo.Orders;
OPEN c;
FETCH NEXT FROM c INTO @id, @amount;
WHILE @@FETCH_STATUS = 0
BEGIN
    IF @amount >= 500
        UPDATE LoopDemo.Orders SET Discount = 10 WHERE OrderID = @id;
    ELSE IF @amount >= 100
        UPDATE LoopDemo.Orders SET Discount = 5 WHERE OrderID = @id;
    FETCH NEXT FROM c INTO @id, @amount;
END;
CLOSE c;
DEALLOCATE c;

SELECT 'Cursor' AS Method, DATEDIFF(MILLISECOND, @start, SYSDATETIME()) AS Milliseconds,
       SUM(Discount) AS TotalDiscount FROM LoopDemo.Orders;
-- Expected: total 35000, after several seconds.
GO
