/* 04-while-loop.sql
   Shows:    no cursor, and just as slow.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:38

   Run the scripts in order, in a test database.
   Everything is in the LoopDemo schema.
   Expected results are in the comments. */

UPDATE LoopDemo.Orders SET Discount = 0;
GO
SET NOCOUNT ON;
DECLARE @start datetime2 = SYSDATETIME(), @id int = 1;

WHILE @id <= 5000
BEGIN
    UPDATE LoopDemo.Orders
    SET Discount = CASE WHEN Amount >= 500 THEN 10 ELSE 5 END
    WHERE OrderID = @id AND Amount >= 100;
    SET @id += 1;
END;

SELECT 'WHILE loop' AS Method, DATEDIFF(MILLISECOND, @start, SYSDATETIME()) AS Milliseconds,
       SUM(Discount) AS TotalDiscount FROM LoopDemo.Orders;
-- Expected: the same total, and about as slow as the cursor.
GO
