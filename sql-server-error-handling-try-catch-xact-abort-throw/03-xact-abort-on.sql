/* 03-xact-abort-on.sql
   Shows:    SET XACT_ABORT ON: any error rolls back the whole transaction.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:45

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

SET XACT_ABORT ON;
BEGIN TRANSACTION;
    INSERT INTO Bakery.Orders (OrderID, OrderDate) VALUES (2002, '20240601');
    INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty) VALUES (2002, 1, 0);  -- Msg 547
COMMIT TRANSACTION;   -- never runs: the error aborted the batch and rolled back
GO
-- Expected 0 rows: order 2002 was rolled back. @@TRANCOUNT is 0.
SELECT OrderID FROM Bakery.Orders WHERE OrderID = 2002;
SELECT @@TRANCOUNT AS OpenTransactions;
GO
