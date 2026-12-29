/* 01-setup-accounts-and-stock.sql
   Shows:    two accounts and one product.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:23

   Run the scripts in order, in a test database.
   Everything is in the DeadDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS DeadDemo.Accounts, DeadDemo.Stock;
DROP SCHEMA IF EXISTS DeadDemo;
GO
CREATE SCHEMA DeadDemo;
GO
CREATE TABLE DeadDemo.Accounts
    (AccountID int NOT NULL PRIMARY KEY, Owner varchar(20) NOT NULL, Balance int NOT NULL);
CREATE TABLE DeadDemo.Stock
    (ProductID int NOT NULL PRIMARY KEY, Name varchar(20) NOT NULL, Quantity int NOT NULL);
INSERT INTO DeadDemo.Accounts VALUES (1, 'Ann', 100), (2, 'Ben', 200);
INSERT INTO DeadDemo.Stock VALUES (1, 'Laptop', 10);
GO
