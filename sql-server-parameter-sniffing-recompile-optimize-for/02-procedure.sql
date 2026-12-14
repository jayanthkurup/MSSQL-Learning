/* 02-procedure.sql
   Shows:    the procedure: one parameter, one SELECT.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    1:59

   Run the scripts in order, in a test database, with the actual
   execution plan on (Ctrl+M). Everything is in the SniffDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER PROCEDURE SniffDemo.GetOrders
    @CustomerID int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT OrderID, OrderDate, Amount
    FROM SniffDemo.Orders
    WHERE CustomerID = @CustomerID;
END;
GO
