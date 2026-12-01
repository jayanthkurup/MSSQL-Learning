/* 03-first-normal-form.sql
   Shows:    1NF: one row per order line, one value per cell.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:00

   Run the scripts in order, in one database (a test database). They
   create real tables in a schema called Bakery; episode 11 builds on them.
   Expected results are in the comments. */

IF OBJECT_ID('Bakery.OrderLines1NF') IS NOT NULL DROP TABLE Bakery.OrderLines1NF;

CREATE TABLE Bakery.OrderLines1NF
(
    OrderID       int          NOT NULL,
    OrderDate     date         NOT NULL,
    CustomerName  varchar(40)  NOT NULL,
    CustomerEmail varchar(60)  NOT NULL,
    CustomerCity  varchar(30)  NOT NULL,
    Product       varchar(30)  NOT NULL,
    UnitPrice     decimal(6,2) NOT NULL,
    Qty           int          NOT NULL,
    PRIMARY KEY (OrderID, Product)
);

INSERT INTO Bakery.OrderLines1NF
VALUES (1001, '20240501', 'Asha Rao', 'asha@example.com', 'Pune',  'Croissant', 2.50, 2),
       (1001, '20240501', 'Asha Rao', 'asha@example.com', 'Pune',  'Baguette',  3.00, 1),
       (1002, '20240501', 'Ben Ng',   'ben@example.com',  'Leeds', 'Croissant', 2.50, 1),
       (1003, '20240502', 'Asha Rao', 'asha@example.com', 'Pune',  'Baguette',  3.00, 3),
       (1003, '20240502', 'Asha Rao', 'asha@example.com', 'Pune',  'Eclair',    4.00, 2);

-- Now it can be summed. Expected: Croissant 3
SELECT Product, SUM(Qty) AS Sold
FROM Bakery.OrderLines1NF
WHERE Product = 'Croissant'
GROUP BY Product;
