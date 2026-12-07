/* 06-cleanup.sql
   Shows:    delete the half-saved order and reset XACT_ABORT.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    5:55

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

-- Order 2001 is the half-saved order from section 2.
DELETE FROM Bakery.Orders WHERE OrderID = 2001;
SET XACT_ABORT OFF;
-- To remove the tables: DROP TABLE Bakery.OrderLines, Bakery.Orders;
GO
