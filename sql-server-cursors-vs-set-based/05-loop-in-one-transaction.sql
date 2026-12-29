/* 05-loop-in-one-transaction.sql
   Shows:    the same loop with a single commit.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:56

   Run the scripts in order, in a test database.
   Everything is in the LoopDemo schema.
   Expected results are in the comments. */

UPDATE LoopDemo.Orders SET Discount = 0;
GO
SET NOCOUNT ON;
DECLARE @start datetime2 = SYSDATETIME(), @id int = 1;

BEGIN TRANSACTION;
WHILE @id <= 5000
BEGIN
    UPDATE LoopDemo.Orders
    SET Discount = CASE WHEN Amount >= 500 THEN 10 ELSE 5 END
    WHERE OrderID = @id AND Amount >= 100;
    SET @id += 1;
END;
COMMIT TRANSACTION;

SELECT 'Loop in one transaction' AS Method, DATEDIFF(MILLISECOND, @start, SYSDATETIME()) AS Milliseconds,
       SUM(Discount) AS TotalDiscount FROM LoopDemo.Orders;
-- Expected: the same total, and much faster.
GO
