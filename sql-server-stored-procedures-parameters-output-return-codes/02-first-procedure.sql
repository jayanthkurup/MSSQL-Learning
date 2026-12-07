/* 02-first-procedure.sql
   Shows:    CREATE OR ALTER PROCEDURE with a parameter, a default and SET NOCOUNT ON.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    1:56

   Run the scripts in order, in a test database. One call in 06 fails
   ON PURPOSE; the comment above it says which error to expect.
   Expected results are in the comments. */

CREATE OR ALTER PROCEDURE Bakery.GetOrderLines
    @OrderID int,
    @MinQty  int = 1          -- a default: callers can leave it out
AS
BEGIN
    SET NOCOUNT ON;
    SELECT OrderID, ProductID, Qty
    FROM Bakery.OrderLines
    WHERE OrderID = @OrderID
      AND Qty >= @MinQty
    ORDER BY ProductID;
END;
GO
