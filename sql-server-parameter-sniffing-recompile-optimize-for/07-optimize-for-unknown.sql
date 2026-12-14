/* 07-optimize-for-unknown.sql
   Shows:    fix 3: OPTIMIZE FOR UNKNOWN (the average, 99.9 rows).
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    5:33

   Run the scripts in order, in a test database, with the actual
   execution plan on (Ctrl+M). Everything is in the SniffDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER PROCEDURE SniffDemo.GetOrdersUnknown
    @CustomerID int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT OrderID, OrderDate, Amount
    FROM SniffDemo.Orders
    WHERE CustomerID = @CustomerID
    OPTION (OPTIMIZE FOR UNKNOWN);
END;
GO
EXEC SniffDemo.GetOrdersUnknown @CustomerID = 2;
-- Expected: the estimate is the average per customer, about 99.9 rows
-- (100,000 orders / 1,001 customers), whatever value is passed. One
-- plan for everyone, chosen for a customer who doesn't exist.
GO
