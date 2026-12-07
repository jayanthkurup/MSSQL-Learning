/* 01-setup-orders.sql
   Shows:    the bakery's Orders and OrderLines, and order 1001 with three lines.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:30

   Run the scripts in order, in a test database. One call in 06 fails
   ON PURPOSE; the comment above it says which error to expect.
   Expected results are in the comments. */

IF SCHEMA_ID('Bakery') IS NULL EXEC('CREATE SCHEMA Bakery');
GO
IF OBJECT_ID('Bakery.OrderLines') IS NOT NULL DROP TABLE Bakery.OrderLines;
IF OBJECT_ID('Bakery.DailySales') IS NOT NULL DROP TABLE Bakery.DailySales;
IF OBJECT_ID('Bakery.Orders')     IS NOT NULL DROP TABLE Bakery.Orders;
GO
CREATE TABLE Bakery.Orders
(
    OrderID   int  NOT NULL CONSTRAINT PK_Orders PRIMARY KEY,
    OrderDate date NOT NULL
);

CREATE TABLE Bakery.OrderLines
(
    OrderID   int NOT NULL CONSTRAINT FK_OrderLines_Orders REFERENCES Bakery.Orders (OrderID),
    ProductID int NOT NULL,
    Qty       int NOT NULL CONSTRAINT CK_OrderLines_Qty CHECK (Qty > 0),
    CONSTRAINT PK_OrderLines PRIMARY KEY (OrderID, ProductID)
);

INSERT INTO Bakery.Orders (OrderID, OrderDate) VALUES (1001, '20240601');
INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty)
VALUES (1001, 1, 3), (1001, 2, 1), (1001, 3, 2);
GO
