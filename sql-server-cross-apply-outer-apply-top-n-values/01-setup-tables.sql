/* 01-setup-tables.sql
   Shows:    four customers, seven orders, and a sales table with one column per quarter.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:28

   Run the scripts in order, in a test database.
   Everything is in the ApplyDemo schema.
   Expected results are in the comments. */

IF SCHEMA_ID('ApplyDemo') IS NULL EXEC('CREATE SCHEMA ApplyDemo');
GO
DROP TABLE IF EXISTS ApplyDemo.Orders;
DROP TABLE IF EXISTS ApplyDemo.Customers;
DROP TABLE IF EXISTS ApplyDemo.QuarterlySales;
GO
CREATE TABLE ApplyDemo.Customers
(
    CustomerID int         NOT NULL PRIMARY KEY,
    Name       varchar(20) NOT NULL
);

CREATE TABLE ApplyDemo.Orders
(
    OrderID    int           NOT NULL PRIMARY KEY,
    CustomerID int           NOT NULL,
    Quantity   int           NOT NULL,
    UnitPrice  decimal(10,2) NOT NULL
);

CREATE TABLE ApplyDemo.QuarterlySales
(
    Region varchar(10) NOT NULL PRIMARY KEY,
    Q1 int NULL, Q2 int NULL, Q3 int NULL, Q4 int NULL
);

INSERT INTO ApplyDemo.Customers (CustomerID, Name)
VALUES (1, 'Ann'), (2, 'Bob'), (3, 'Chen'), (4, 'Dana');

INSERT INTO ApplyDemo.Orders (OrderID, CustomerID, Quantity, UnitPrice)
VALUES (1, 1, 2, 30.00), (2, 1, 1, 90.00), (3, 1, 5, 10.00), (4, 1, 3, 40.00),
       (5, 2, 4, 25.00), (6, 2, 1, 15.00),
       (7, 3, 2, 35.00);                    -- Dana has no orders

INSERT INTO ApplyDemo.QuarterlySales (Region, Q1, Q2, Q3, Q4)
VALUES ('North', 100, 150, 120, 130),
       ('South', 100,  90, NULL, 110);

SELECT (SELECT COUNT(*) FROM ApplyDemo.Customers) AS Customers,
       (SELECT COUNT(*) FROM ApplyDemo.Orders)    AS Orders;
-- Expected: 4   7
GO
