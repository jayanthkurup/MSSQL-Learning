/* 01-setup-orders.sql
   Shows:    200,000 orders with an email address; also switches on STATISTICS IO.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:24

   Run the scripts in order, in a test database.
   Everything is in the ComputedDemo schema.
   Expected results are in the comments. */

DROP PROCEDURE IF EXISTS ComputedDemo.OldFix;
DROP TABLE IF EXISTS ComputedDemo.Orders;
DROP SCHEMA IF EXISTS ComputedDemo;
GO
CREATE SCHEMA ComputedDemo;
GO
CREATE TABLE ComputedDemo.Orders
    (OrderID int NOT NULL PRIMARY KEY, Email varchar(60) NOT NULL, OrderDate date NOT NULL,
     Quantity int NOT NULL, Price decimal(9,2) NOT NULL, Note char(100) NOT NULL);
INSERT INTO ComputedDemo.Orders
SELECT n, CONCAT('user', n % 5000, CASE WHEN n % 100 = 0 THEN '@contoso.com' ELSE '@example.com' END),
       DATEADD(day, n % 700, '2025-01-01'), n % 10 + 1, n % 500 + 0.5, 'text'
FROM (SELECT TOP (200000) CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS int) AS n
      FROM sys.all_columns AS a CROSS JOIN sys.all_columns AS b) AS t;
SET STATISTICS IO ON;
GO
