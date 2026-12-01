/* 05-second-normal-form.sql
   Shows:    2NF: Products, Orders and OrderLines.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:49

   Run the scripts in order, in one database (a test database). They
   create real tables in a schema called Bakery; episode 11 builds on them.
   Expected results are in the comments. */

-- In 1NF the key is (OrderID, Product). OrderDate and the customer
-- columns depend on OrderID alone; UnitPrice depends on Product alone.
-- So they move to their own tables.
IF OBJECT_ID('Bakery.OrderLines') IS NOT NULL DROP TABLE Bakery.OrderLines;
IF OBJECT_ID('Bakery.Orders')     IS NOT NULL DROP TABLE Bakery.Orders;
IF OBJECT_ID('Bakery.Customers')  IS NOT NULL DROP TABLE Bakery.Customers;
IF OBJECT_ID('Bakery.Products')   IS NOT NULL DROP TABLE Bakery.Products;
GO   -- a new batch, so a re-run compiles against the new tables, not the 3NF Orders

CREATE TABLE Bakery.Products
(
    ProductID int          NOT NULL PRIMARY KEY,
    Name      varchar(30)  NOT NULL,
    UnitPrice decimal(6,2) NOT NULL
);

CREATE TABLE Bakery.Orders
(
    OrderID       int         NOT NULL PRIMARY KEY,
    OrderDate     date        NOT NULL,
    CustomerName  varchar(40) NOT NULL,
    CustomerEmail varchar(60) NOT NULL,
    CustomerCity  varchar(30) NOT NULL
);

CREATE TABLE Bakery.OrderLines
(
    OrderID   int NOT NULL REFERENCES Bakery.Orders (OrderID),
    ProductID int NOT NULL REFERENCES Bakery.Products (ProductID),
    Qty       int NOT NULL,
    PRIMARY KEY (OrderID, ProductID)
);

INSERT INTO Bakery.Products (ProductID, Name, UnitPrice)
VALUES (1, 'Croissant', 2.50), (2, 'Baguette', 3.00), (3, 'Eclair', 4.00),
       (4, 'Macaron',   1.50);   -- the insert anomaly is gone: no order needed

INSERT INTO Bakery.Orders (OrderID, OrderDate, CustomerName, CustomerEmail, CustomerCity)
VALUES (1001, '20240501', 'Asha Rao', 'asha@example.com', 'Pune'),
       (1002, '20240501', 'Ben Ng',   'ben@example.com',  'Leeds'),
       (1003, '20240502', 'Asha Rao', 'asha@example.com', 'Pune');

INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty)
VALUES (1001, 1, 2), (1001, 2, 1), (1002, 1, 1), (1003, 2, 3), (1003, 3, 2);
GO
