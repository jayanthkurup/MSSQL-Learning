/* 05-option-recompile.sql
   Shows:    fix 1: OPTION (RECOMPILE).
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    4:22

   Run the scripts in order, in a test database, with the actual
   execution plan on (Ctrl+M). Everything is in the SniffDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER PROCEDURE SniffDemo.GetOrdersRecompile
    @CustomerID int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT OrderID, OrderDate, Amount
    FROM SniffDemo.Orders
    WHERE CustomerID = @CustomerID
    OPTION (RECOMPILE);
END;
GO
EXEC SniffDemo.GetOrdersRecompile @CustomerID = 2;   -- seek + lookup
EXEC SniffDemo.GetOrdersRecompile @CustomerID = 1;   -- scan
-- Expected: each call gets the plan for its own value. The cost is a
-- compile on every call.
GO
