/* 07-default.sql
   Shows:    DEFAULT: a value when none is given.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    6:39

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

INSERT INTO Bakery.Orders (OrderID, OrderDate, CustomerID)
VALUES (1004, '20240503', 2);
-- Expected 1 row: 1004, Status 'New'
SELECT OrderID, Status FROM Bakery.Orders WHERE OrderID = 1004;
GO
