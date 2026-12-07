/* 06-when-it-fails.sql
   Shows:    the error reaches the caller's TRY...CATCH; nothing is half saved.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    5:59

   Run the scripts in order, in a test database. One call in 06 fails
   ON PURPOSE; the comment above it says which error to expect.
   Expected results are in the comments. */

DECLARE @rc int, @lines int;
BEGIN TRY
    EXEC @rc = Bakery.AddOrder @OrderID = 3002, @ProductID = 1, @Qty = 0,
                               @LineCount = @lines OUTPUT;
END TRY
BEGIN CATCH
    -- Expected 1 row: ErrorNumber 547 (the CHECK on Qty), OpenTransactions 0
    SELECT ERROR_NUMBER() AS ErrorNumber, @@TRANCOUNT AS OpenTransactions;
END CATCH;
GO
-- Expected 0 rows: order 3002 was rolled back inside the procedure.
SELECT OrderID FROM Bakery.Orders WHERE OrderID = 3002;
GO
