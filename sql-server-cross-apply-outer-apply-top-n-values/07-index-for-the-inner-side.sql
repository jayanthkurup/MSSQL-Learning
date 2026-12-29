/* 07-index-for-the-inner-side.sql
   Shows:    the index on the customer column that the video names. On a large table,
             the inner side of CROSS APPLY then seeks each customer's orders instead
             of reading the whole table.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:28

   Run it after 05 and before 06-cleanup, in a test database.
   Everything is in the ApplyDemo schema. This script makes its own bigger orders
   table, and drops it at the end. Expected results are in the comments. */

-- 100,000 orders for 1,000 customer numbers: 100 orders each.
DROP TABLE IF EXISTS ApplyDemo.BigOrders;
CREATE TABLE ApplyDemo.BigOrders
(
    OrderID    int           NOT NULL PRIMARY KEY,
    CustomerID int           NOT NULL,
    Quantity   int           NOT NULL,
    UnitPrice  decimal(10,2) NOT NULL
);
INSERT INTO ApplyDemo.BigOrders (OrderID, CustomerID, Quantity, UnitPrice)
SELECT n, n % 1000 + 1, n % 7 + 1, n % 50 + 5.00
FROM (SELECT TOP (100000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
      FROM sys.all_columns AS a CROSS JOIN sys.all_columns AS b) AS t;
GO

-- The top 2 orders for each customer, from 02, on the big table. Run it, then look
-- at the Messages tab.
SET STATISTICS IO ON;
SELECT c.Name, t.OrderID, t.Amount
FROM ApplyDemo.Customers AS c
CROSS APPLY (SELECT TOP (2) o.OrderID, o.Quantity * o.UnitPrice AS Amount
             FROM ApplyDemo.BigOrders AS o
             WHERE o.CustomerID = c.CustomerID
             ORDER BY o.Quantity * o.UnitPrice DESC, o.OrderID) AS t
ORDER BY c.CustomerID, t.Amount DESC, t.OrderID;
SET STATISTICS IO OFF;
-- Expected 8 rows, two for each customer: Ann 1000 and 8000 (35.00),
-- Bob 2001 and 9001 (42.00), Chen 3002 and 10002 (49.00), Dana 4003 and 11003 (56.00).
-- In Messages: BigOrders, scan count 4, about 1,500 logical reads: the whole table, four times.
GO

-- The index: the customer first, and the two columns the inner query needs.
CREATE INDEX IX_BigOrders_CustomerID ON ApplyDemo.BigOrders (CustomerID)
    INCLUDE (Quantity, UnitPrice);
GO

-- The same query. In the actual plan (Ctrl+M in SSMS), the inner side is now an
-- Index Seek on IX_BigOrders_CustomerID, once for each customer.
SET STATISTICS IO ON;
SELECT c.Name, t.OrderID, t.Amount
FROM ApplyDemo.Customers AS c
CROSS APPLY (SELECT TOP (2) o.OrderID, o.Quantity * o.UnitPrice AS Amount
             FROM ApplyDemo.BigOrders AS o
             WHERE o.CustomerID = c.CustomerID
             ORDER BY o.Quantity * o.UnitPrice DESC, o.OrderID) AS t
ORDER BY c.CustomerID, t.Amount DESC, t.OrderID;
SET STATISTICS IO OFF;
-- Expected: the same 8 rows. In Messages: BigOrders, scan count 4, 9 logical reads.
GO

DROP TABLE ApplyDemo.BigOrders;
GO
