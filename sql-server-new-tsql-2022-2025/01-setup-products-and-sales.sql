/* 01-setup-products-and-sales.sql
   Shows:    four products with missing prices, and four days with sales.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:26

   Run the scripts in order, in a test database.
   Everything is in the NewDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS NewDemo.Sales, NewDemo.Products;
DROP SCHEMA IF EXISTS NewDemo;
GO
CREATE SCHEMA NewDemo;
GO
CREATE TABLE NewDemo.Products
    (Name varchar(20) NOT NULL PRIMARY KEY, WebPrice int NULL, ShopPrice int NULL, OldPrice int NULL);
INSERT INTO NewDemo.Products VALUES
    ('Laptop', 900, 950, 900), ('Mouse', 20, 18, 25), ('Screen', NULL, 210, NULL), ('Cable', 8, NULL, NULL);
CREATE TABLE NewDemo.Sales (SaleDate date NOT NULL PRIMARY KEY, Amount int NOT NULL);
INSERT INTO NewDemo.Sales VALUES
    ('2026-12-01', 100), ('2026-12-02', 50), ('2026-12-05', 70), ('2026-12-07', 30);
GO
