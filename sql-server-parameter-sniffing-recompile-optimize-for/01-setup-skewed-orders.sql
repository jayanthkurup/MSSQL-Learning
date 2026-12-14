/* 01-setup-skewed-orders.sql
   Shows:    100,000 orders: customer 1 has 99,000, customers 2-1001 one each.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:28

   Run the scripts in order, in a test database, with the actual
   execution plan on (Ctrl+M). Everything is in the SniffDemo schema.
   Expected results are in the comments. */

IF SCHEMA_ID('SniffDemo') IS NULL EXEC('CREATE SCHEMA SniffDemo');
GO
DROP PROCEDURE IF EXISTS SniffDemo.GetOrders;
DROP PROCEDURE IF EXISTS SniffDemo.GetOrdersRecompile;
DROP PROCEDURE IF EXISTS SniffDemo.GetOrdersForBig;
DROP PROCEDURE IF EXISTS SniffDemo.GetOrdersUnknown;
DROP TABLE     IF EXISTS SniffDemo.Orders;
GO
CREATE TABLE SniffDemo.Orders
(
    OrderID    int IDENTITY(1, 1) NOT NULL PRIMARY KEY,   -- clustered
    CustomerID int           NOT NULL,
    OrderDate  date          NOT NULL,
    Amount     decimal(10,2) NOT NULL
);

-- Customer 1 places 99,000 orders; customers 2 to 1001 place one each.
-- On SQL Server 2022+ at compatibility level 160 (Azure SQL's default),
-- Parameter Sensitive Plan (PSP) optimization can keep separate plans
-- for skewed values. This data stays just below the skew where PSP is
-- seen to engage, so the classic problem still shows. If you scale
-- customer 1 up, you may see PSP instead.
INSERT INTO SniffDemo.Orders (CustomerID, OrderDate, Amount)
SELECT CASE WHEN n <= 99000 THEN 1 ELSE n - 98999 END,
       DATEADD(day, n % 365, '20240101'),
       n % 50 + 10
FROM (SELECT TOP (100000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
      FROM sys.all_columns AS a CROSS JOIN sys.all_columns AS b) AS numbers;

CREATE INDEX IX_Orders_CustomerID ON SniffDemo.Orders (CustomerID);

SELECT COUNT(*) AS Orders, COUNT(DISTINCT CustomerID) AS Customers,
       SUM(CASE WHEN CustomerID = 1 THEN 1 ELSE 0 END) AS BigCustomerOrders
FROM SniffDemo.Orders;
-- Expected: 100000   1001   99000
GO
