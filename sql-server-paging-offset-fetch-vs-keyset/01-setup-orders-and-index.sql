/* 01-setup-orders-and-index.sql
   Shows:    100,000 orders, and an index that matches the sort.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:24

   Run the scripts in order, in a test database.
   Everything is in the PageDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS PageDemo.Orders;
DROP SCHEMA IF EXISTS PageDemo;
GO
CREATE SCHEMA PageDemo;
GO
CREATE TABLE PageDemo.Orders
(
    OrderID   int NOT NULL PRIMARY KEY,
    OrderDate date NOT NULL,
    Customer  varchar(40) NOT NULL,
    Amount    decimal(9,2) NOT NULL
);
INSERT INTO PageDemo.Orders (OrderID, OrderDate, Customer, Amount)
SELECT n, DATEADD(DAY, (n - 1) / 100, '2023-01-01'),
       CONCAT('Customer ', n % 5000), 10 + n % 90
FROM (SELECT TOP (100000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
      FROM sys.all_columns AS a CROSS JOIN sys.all_columns AS b) AS t;

CREATE INDEX IX_Orders_Date
    ON PageDemo.Orders (OrderDate DESC, OrderID DESC) INCLUDE (Customer, Amount);
GO
SET STATISTICS IO ON;
GO
