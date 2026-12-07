/* 01-setup-tables-with-constraints.sql
   Shows:    the bakery's tables from episode 10, rebuilt with named constraints.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:32

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

IF SCHEMA_ID('Bakery') IS NULL EXEC('CREATE SCHEMA Bakery');
GO
IF OBJECT_ID('Bakery.DailySales') IS NOT NULL DROP TABLE Bakery.DailySales;
IF OBJECT_ID('Bakery.OrderLines') IS NOT NULL DROP TABLE Bakery.OrderLines;
IF OBJECT_ID('Bakery.Orders')     IS NOT NULL DROP TABLE Bakery.Orders;
IF OBJECT_ID('Bakery.Customers')  IS NOT NULL DROP TABLE Bakery.Customers;
IF OBJECT_ID('Bakery.Products')   IS NOT NULL DROP TABLE Bakery.Products;
GO

CREATE TABLE Bakery.Customers
(
    CustomerID int         NOT NULL CONSTRAINT PK_Customers PRIMARY KEY,
    Name       varchar(40) NOT NULL,
    Email      varchar(60) NOT NULL CONSTRAINT UQ_Customers_Email UNIQUE,
    City       varchar(30) NOT NULL
);

CREATE TABLE Bakery.Products
(
    ProductID int          NOT NULL CONSTRAINT PK_Products PRIMARY KEY,
    Name      varchar(30)  NOT NULL,
    UnitPrice decimal(6,2) NOT NULL CONSTRAINT CK_Products_Price CHECK (UnitPrice > 0)
);

CREATE TABLE Bakery.Orders
(
    OrderID    int         NOT NULL CONSTRAINT PK_Orders PRIMARY KEY,
    OrderDate  date        NOT NULL,
    CustomerID int         NOT NULL
        CONSTRAINT FK_Orders_Customers REFERENCES Bakery.Customers (CustomerID),
    Status     varchar(10) NOT NULL CONSTRAINT DF_Orders_Status DEFAULT ('New')
);

CREATE TABLE Bakery.OrderLines
(
    OrderID   int NOT NULL
        CONSTRAINT FK_OrderLines_Orders REFERENCES Bakery.Orders (OrderID)
        ON DELETE CASCADE,
    ProductID int NOT NULL
        CONSTRAINT FK_OrderLines_Products REFERENCES Bakery.Products (ProductID),
    Qty       int NOT NULL CONSTRAINT CK_OrderLines_Qty CHECK (Qty > 0),
    CONSTRAINT PK_OrderLines PRIMARY KEY (OrderID, ProductID)
);

INSERT INTO Bakery.Customers (CustomerID, Name, Email, City)
VALUES (1, 'Asha Rao', 'asha@example.com', 'Pune'),
       (2, 'Ben Ng',   'ben@example.com',  'Leeds');

INSERT INTO Bakery.Products (ProductID, Name, UnitPrice)
VALUES (1, 'Croissant', 2.50), (2, 'Baguette', 3.00), (3, 'Eclair', 4.00),
       (4, 'Macaron',   1.50);

INSERT INTO Bakery.Orders (OrderID, OrderDate, CustomerID)
VALUES (1001, '20240501', 1), (1002, '20240501', 2), (1003, '20240502', 1);

INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty)
VALUES (1001, 1, 2), (1001, 2, 1), (1002, 1, 1), (1003, 2, 3), (1003, 3, 2);
GO
