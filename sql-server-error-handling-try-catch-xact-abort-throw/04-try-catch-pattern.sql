/* 04-try-catch-pattern.sql
   Shows:    the pattern: XACT_ABORT ON + TRY...CATCH + XACT_STATE() + THROW; nothing left open.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    3:17

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

SET XACT_ABORT ON;
BEGIN TRY
    BEGIN TRANSACTION;
        INSERT INTO Bakery.Orders (OrderID, OrderDate) VALUES (2003, '20240601');
        INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty) VALUES (2003, 1, 0);
    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    -- Expected 1 row: ErrorNumber 547, XactState -1 (doomed: it can only be rolled back)
    SELECT ERROR_NUMBER() AS ErrorNumber, XACT_STATE() AS XactState;
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    THROW;   -- re-raise the original error: the caller still sees Msg 547
END CATCH;
GO
-- Expected 0 rows, and 0 open transactions: the batch left nothing behind.
SELECT OrderID FROM Bakery.Orders WHERE OrderID = 2003;
SELECT @@TRANCOUNT AS OpenTransactions;
GO

-- XACT_STATE() in a CATCH block:
--    1  a transaction is open and can still be committed or rolled back
--   -1  a transaction is open but doomed: only ROLLBACK is allowed
--    0  no transaction is open
-- With XACT_ABORT ON, an error inside a transaction leaves -1. (With no
-- transaction open, as in section 5's TRY blocks, XACT_STATE() is 0.)
