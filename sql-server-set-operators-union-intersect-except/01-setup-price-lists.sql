/* 01-setup-price-lists.sql
   Shows:    two price lists, last year's and this year's, five products each.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:30

   Run the scripts in order, in a test database.
   Everything is in the SetDemo schema.
   Expected results are in the comments. */

IF SCHEMA_ID('SetDemo') IS NULL EXEC('CREATE SCHEMA SetDemo');
GO
DROP TABLE IF EXISTS SetDemo.PricesOld;
DROP TABLE IF EXISTS SetDemo.PricesNew;
GO
CREATE TABLE SetDemo.PricesOld
(
    ProductID int           NOT NULL PRIMARY KEY,
    Name      varchar(20)   NOT NULL,
    Price     decimal(10,2) NULL          -- NULL: price not set yet
);

CREATE TABLE SetDemo.PricesNew
(
    ProductID int           NOT NULL PRIMARY KEY,
    Name      varchar(20)   NOT NULL,
    Price     decimal(10,2) NULL
);

INSERT INTO SetDemo.PricesOld (ProductID, Name, Price)
VALUES (1, 'Kettle', 30.00), (2, 'Toaster', 25.00), (3, 'Mug', 8.00),
       (4, 'Teapot', 22.00), (5, 'Cup', NULL);

INSERT INTO SetDemo.PricesNew (ProductID, Name, Price)
VALUES (1, 'Kettle', 30.00), (2, 'Toaster', 27.00), (3, 'Mug', 8.00),
       (5, 'Cup', NULL), (6, 'Jug', 12.00);

SELECT (SELECT COUNT(*) FROM SetDemo.PricesOld) AS OldRows,
       (SELECT COUNT(*) FROM SetDemo.PricesNew) AS NewRows;
-- Expected: 5   5
GO
