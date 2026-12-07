/* 07-cleanup.sql
   Shows:    delete the test order (commented drops for the procedures and tables).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    6:31

   Run the scripts in order, in a test database. One call in 06 fails
   ON PURPOSE; the comment above it says which error to expect.
   Expected results are in the comments. */

-- DROP PROCEDURE IF EXISTS Bakery.AddOrder, Bakery.GetOrderLines;
-- DROP TABLE IF EXISTS Bakery.OrderLines, Bakery.Orders;
DELETE FROM Bakery.OrderLines WHERE OrderID = 3001;
DELETE FROM Bakery.Orders     WHERE OrderID = 3001;
GO
