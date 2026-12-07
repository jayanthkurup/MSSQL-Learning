/* 04-addorder-output-return.sql
   Shows:    a procedure with an OUTPUT parameter, return codes and episode 12's error-handling pattern.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    3:53

   Run the scripts in order, in a test database. One call in 06 fails
   ON PURPOSE; the comment above it says which error to expect.
   Expected results are in the comments. */

CREATE OR ALTER PROCEDURE Bakery.AddOrder
    @OrderID   int,
    @ProductID int,
    @Qty       int,
    @LineCount int OUTPUT     -- a value handed back to the caller
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF EXISTS (SELECT 1 FROM Bakery.Orders WHERE OrderID = @OrderID)
        RETURN 1;             -- return code 1: the order already exists, nothing done

    BEGIN TRY
        BEGIN TRANSACTION;
            INSERT INTO Bakery.Orders (OrderID, OrderDate) VALUES (@OrderID, '20240601');
            INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty) VALUES (@OrderID, @ProductID, @Qty);
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
        THROW;                -- errors are raised, not returned as codes
    END CATCH;

    SELECT @LineCount = COUNT(*) FROM Bakery.OrderLines WHERE OrderID = @OrderID;
    RETURN 0;                 -- return code 0: success
END;
GO
