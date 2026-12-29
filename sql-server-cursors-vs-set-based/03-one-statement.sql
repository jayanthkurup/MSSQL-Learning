/* 03-one-statement.sql
   Shows:    the same rule in one UPDATE.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:17

   Run the scripts in order, in a test database.
   Everything is in the LoopDemo schema.
   Expected results are in the comments. */

UPDATE LoopDemo.Orders SET Discount = 0;
GO
DECLARE @start datetime2 = SYSDATETIME();

UPDATE LoopDemo.Orders
SET Discount = CASE WHEN Amount >= 500 THEN 10 ELSE 5 END
WHERE Amount >= 100;

SELECT 'One statement' AS Method, DATEDIFF(MILLISECOND, @start, SYSDATETIME()) AS Milliseconds,
       SUM(Discount) AS TotalDiscount FROM LoopDemo.Orders;
-- Expected: the same total, in a small part of a second.
GO
