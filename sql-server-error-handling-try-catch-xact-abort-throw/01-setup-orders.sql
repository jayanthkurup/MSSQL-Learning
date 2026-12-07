/* 01-setup-orders.sql
   Shows:    the bakery's Orders and OrderLines, with the CHECK (Qty > 0) from episode 11.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:24

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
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
GO
