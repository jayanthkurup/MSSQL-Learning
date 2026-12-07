/* 01-setup-shop-orderlines.sql
   Shows:    the Shop schema and six order lines (drops only Shop's own objects).
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:28

   Run the scripts in order, in a test database. Everything is in
   the Shop schema; 01 rebuilds it, so you can start again any time.
   Expected results are in the comments. */

IF SCHEMA_ID('Shop') IS NULL EXEC('CREATE SCHEMA Shop');
GO
DROP VIEW     IF EXISTS Shop.LineTotals;
DROP FUNCTION IF EXISTS Shop.LinesForOrder;
DROP FUNCTION IF EXISTS Shop.WithVat;
DROP FUNCTION IF EXISTS Shop.DaysSince;
DROP FUNCTION IF EXISTS Shop.WithVatTable;
DROP TABLE    IF EXISTS Shop.OrderLines;
GO
CREATE TABLE Shop.OrderLines
(
    LineID    int           NOT NULL PRIMARY KEY,
    OrderID   int           NOT NULL,
    ProductID int           NOT NULL,
    Qty       int           NOT NULL,
    UnitPrice decimal(10,2) NOT NULL
);

INSERT INTO Shop.OrderLines (LineID, OrderID, ProductID, Qty, UnitPrice)
VALUES (1, 1001, 1, 2,  25.00), (2, 1001, 2, 1, 120.00),
       (3, 1002, 3, 5,   9.50), (4, 1003, 1, 4,  25.00),
       (5, 1003, 4, 1,  80.00), (6, 1004, 2, 3, 120.00);
GO
