/* 03-foreign-key.sql
   Shows:    FOREIGN KEY: an orphan insert and an in-use delete both fail (Msg 547).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:05

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

-- An order line for a product that doesn't exist.
-- Expected: fails with Msg 547, "The INSERT statement conflicted with
-- the FOREIGN KEY constraint "FK_OrderLines_Products"."
INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty)
VALUES (1002, 99, 1);
GO

-- Deleting a product that order lines still use.
-- Expected: fails with Msg 547, "The DELETE statement conflicted with
-- the REFERENCE constraint "FK_OrderLines_Products"."
DELETE FROM Bakery.Products WHERE ProductID = 1;
GO
