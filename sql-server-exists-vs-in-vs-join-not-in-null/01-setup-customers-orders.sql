/* 01-setup-customers-orders.sql
   Shows:    five customers and seven orders, one of them with a NULL customer.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:28

   Run the scripts in order, in a test database.
   Everything is in the MatchDemo schema.
   Expected results are in the comments. */

IF SCHEMA_ID('MatchDemo') IS NULL EXEC('CREATE SCHEMA MatchDemo');
GO
DROP TABLE IF EXISTS MatchDemo.Orders;
DROP TABLE IF EXISTS MatchDemo.Customers;
GO
CREATE TABLE MatchDemo.Customers
(
    CustomerID int         NOT NULL PRIMARY KEY,
    Name       varchar(20) NOT NULL
);

CREATE TABLE MatchDemo.Orders
(
    OrderID    int           NOT NULL PRIMARY KEY,
    CustomerID int           NULL,        -- NULL: a guest checkout
    Amount     decimal(10,2) NOT NULL
);

INSERT INTO MatchDemo.Customers (CustomerID, Name)
VALUES (1, 'Ann'), (2, 'Bob'), (3, 'Chen'), (4, 'Dana'), (5, 'Eve');

INSERT INTO MatchDemo.Orders (OrderID, CustomerID, Amount)
VALUES (1, 1, 20.00), (2, 1, 35.00),
       (3, 2, 15.00), (4, 2, 40.00), (5, 2, 10.00),
       (6, 4, 60.00),
       (7, NULL, 25.00);

SELECT (SELECT COUNT(*) FROM MatchDemo.Customers) AS Customers,
       (SELECT COUNT(*) FROM MatchDemo.Orders)    AS Orders;
-- Expected: 5   7
GO
