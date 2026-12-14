/* 01-setup-orders.sql
   Shows:    100,000 orders for 1,000 customers, with an index on CustomerID.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:23

   Run the scripts in order, in one query window, in a test database.
   Everything is in the HoldDemo schema.
   Expected results are in the comments. */

IF SCHEMA_ID('HoldDemo') IS NULL EXEC('CREATE SCHEMA HoldDemo');
GO
DROP PROCEDURE IF EXISTS HoldDemo.BigCustomerOrders;
DROP TABLE     IF EXISTS HoldDemo.Orders;
GO
CREATE TABLE HoldDemo.Orders
(
    OrderID    int IDENTITY(1, 1) NOT NULL PRIMARY KEY,   -- clustered
    CustomerID int           NOT NULL,
    OrderDate  date          NOT NULL,
    Amount     decimal(10,2) NOT NULL
);

INSERT INTO HoldDemo.Orders (CustomerID, OrderDate, Amount)
SELECT (n - 1) % 1000 + 1,
       DATEADD(day, n % 365, '20240101'),
       (n - 1) % 50 + 10
FROM (SELECT TOP (100000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
      FROM sys.all_columns AS a CROSS JOIN sys.all_columns AS b) AS numbers;

CREATE INDEX IX_Orders_CustomerID ON HoldDemo.Orders (CustomerID);

SELECT COUNT(*) AS Orders, COUNT(DISTINCT CustomerID) AS Customers
FROM HoldDemo.Orders;
-- Expected: 100000   1000
GO
