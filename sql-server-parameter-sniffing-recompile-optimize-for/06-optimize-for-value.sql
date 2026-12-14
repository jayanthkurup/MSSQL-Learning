/* 06-optimize-for-value.sql
   Shows:    fix 2: OPTIMIZE FOR (@CustomerID = 1).
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    5:04

   Run the scripts in order, in a test database, with the actual
   execution plan on (Ctrl+M). Everything is in the SniffDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER PROCEDURE SniffDemo.GetOrdersForBig
    @CustomerID int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT OrderID, OrderDate, Amount
    FROM SniffDemo.Orders
    WHERE CustomerID = @CustomerID
    OPTION (OPTIMIZE FOR (@CustomerID = 1));
END;
GO
EXEC SniffDemo.GetOrdersForBig @CustomerID = 2;      -- still planned for customer 1
-- Expected: 1 row, with the plan for customer 1 (a scan), whichever
-- value arrives first. Predictable, tuned for the value you name.
GO
