/* 01-setup-orders.sql
   Shows:    5,000 orders without a discount.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:25

   Run the scripts in order, in a test database.
   Everything is in the LoopDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS LoopDemo.Orders, LoopDemo.Customers;
DROP SCHEMA IF EXISTS LoopDemo;
GO
CREATE SCHEMA LoopDemo;
GO
CREATE TABLE LoopDemo.Orders
    (OrderID int NOT NULL PRIMARY KEY, Amount int NOT NULL, Discount int NOT NULL DEFAULT 0);
CREATE TABLE LoopDemo.Customers
    (CustomerID int NOT NULL PRIMARY KEY, Name varchar(20) NOT NULL);
INSERT INTO LoopDemo.Orders (OrderID, Amount)
SELECT n, 10 + n % 990
FROM (SELECT TOP (5000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
      FROM sys.all_columns AS a CROSS JOIN sys.all_columns AS b) AS t;
INSERT INTO LoopDemo.Customers VALUES (1, 'Ann'), (2, 'Ben'), (3, 'Cara');
GO
