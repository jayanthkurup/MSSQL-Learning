/* 02-primary-key.sql
   Shows:    PRIMARY KEY: a duplicate key fails (Msg 2627).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:38

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

-- Expected: fails with Msg 2627, "Violation of PRIMARY KEY constraint
-- 'PK_Orders'. Cannot insert duplicate key ..."
INSERT INTO Bakery.Orders (OrderID, OrderDate, CustomerID)
VALUES (1001, '20240503', 2);
GO
