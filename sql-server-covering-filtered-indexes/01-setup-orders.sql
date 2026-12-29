/* 01-setup-orders.sql
   Shows:    200,000 orders and one index; also switches on STATISTICS IO.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:22

   Run the scripts in order, in a test database.
   Everything is in the CoverDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS CoverDemo.Orders, CoverDemo.Users;
DROP SCHEMA IF EXISTS CoverDemo;
GO
CREATE SCHEMA CoverDemo;
GO
CREATE TABLE CoverDemo.Orders
    (OrderID int NOT NULL PRIMARY KEY, CustomerID int NOT NULL, OrderDate date NOT NULL,
     Amount int NOT NULL, Status varchar(10) NOT NULL, Note char(200) NOT NULL);
INSERT INTO CoverDemo.Orders
SELECT n, n % 200 + 1, DATEADD(day, n % 700, '2025-01-01'), n * 7919 % 1000,
       CASE WHEN n % 200 = 0 THEN 'Open' ELSE 'Shipped' END, 'text'
FROM (SELECT TOP (200000) CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS int) AS n
      FROM sys.all_columns AS a CROSS JOIN sys.all_columns AS b) AS t;
CREATE INDEX IX_Customer ON CoverDemo.Orders (CustomerID);
SET STATISTICS IO ON;
GO
