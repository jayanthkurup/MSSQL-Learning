/* 01-order-sheet.sql
   Shows:    the starting point: one wide order sheet with a list of items in one cell.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:33

   Run the scripts in order, in one database (a test database). They
   create real tables in a schema called Bakery; episode 11 builds on them.
   Expected results are in the comments. */

IF SCHEMA_ID('Bakery') IS NULL EXEC('CREATE SCHEMA Bakery');
GO
IF OBJECT_ID('Bakery.OrderSheet') IS NOT NULL DROP TABLE Bakery.OrderSheet;

CREATE TABLE Bakery.OrderSheet
(
    OrderID       int          NOT NULL PRIMARY KEY,
    OrderDate     date         NOT NULL,
    CustomerName  varchar(40)  NOT NULL,
    CustomerEmail varchar(60)  NOT NULL,
    CustomerCity  varchar(30)  NOT NULL,
    Items         varchar(200) NOT NULL   -- several products in one cell
);

INSERT INTO Bakery.OrderSheet (OrderID, OrderDate, CustomerName, CustomerEmail, CustomerCity, Items)
VALUES (1001, '20240501', 'Asha Rao', 'asha@example.com', 'Pune',  'Croissant x2; Baguette x1'),
       (1002, '20240501', 'Ben Ng',   'ben@example.com',  'Leeds', 'Croissant x1'),
       (1003, '20240502', 'Asha Rao', 'asha@example.com', 'Pune',  'Baguette x3; Eclair x2');
