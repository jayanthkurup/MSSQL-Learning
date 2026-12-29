/* 01-setup-orders.sql
   Shows:    200,000 orders and two indexes; also switches on STATISTICS IO.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:19

   Run the scripts in order, in a test database.
   Everything is in the SearchDemo schema.
   Expected results are in the comments. */

DROP PROCEDURE IF EXISTS SearchDemo.FindOrders, SearchDemo.FindOrdersRecompile,
                         SearchDemo.FindOrdersDynamic, SearchDemo.FindOrdersBranch;
DROP TABLE IF EXISTS SearchDemo.Orders;
DROP SCHEMA IF EXISTS SearchDemo;
GO
CREATE SCHEMA SearchDemo;
GO
CREATE TABLE SearchDemo.Orders
    (OrderID int NOT NULL PRIMARY KEY, CustomerID int NOT NULL, OrderDate date NOT NULL,
     City varchar(20) NOT NULL, Note char(100) NOT NULL);
INSERT INTO SearchDemo.Orders
SELECT n, n % 5000 + 1, DATEADD(day, n % 2000, '2021-01-01'),
       CASE n % 100 WHEN 0 THEN 'Bern' WHEN 1 THEN 'Oslo' ELSE 'Paris' END, 'text'
FROM (SELECT TOP (200000) CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS int) AS n
      FROM sys.all_columns AS a CROSS JOIN sys.all_columns AS b) AS t;
CREATE INDEX IX_CustomerID ON SearchDemo.Orders (CustomerID);
CREATE INDEX IX_OrderDate  ON SearchDemo.Orders (OrderDate);
GO
SET STATISTICS IO ON;
GO
