/* 01-setup-products-and-log.sql
   Shows:    three products, and an empty price log.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:39

   Run the scripts in order, in a test database.
   Everything is in the TriggerDemo schema.
   Expected results are in the comments. */

DROP TRIGGER IF EXISTS trg_TriggerDemo_NoDrop ON DATABASE;  -- in case a run stopped early
DROP TABLE IF EXISTS TriggerDemo.Products, TriggerDemo.PriceLog;
DROP SCHEMA IF EXISTS TriggerDemo;
GO
CREATE SCHEMA TriggerDemo;
GO
CREATE TABLE TriggerDemo.Products
(
    ProductID int NOT NULL PRIMARY KEY,
    Name      varchar(20) NOT NULL,
    Price     decimal(9,2) NOT NULL,
    IsActive  bit NOT NULL DEFAULT 1
);
CREATE TABLE TriggerDemo.PriceLog
    (ProductID int NOT NULL, OldPrice decimal(9,2) NOT NULL, NewPrice decimal(9,2) NOT NULL);
INSERT INTO TriggerDemo.Products (ProductID, Name, Price) VALUES
    (1, 'Laptop', 900), (2, 'Mouse', 15), (3, 'Bag', 40);
GO
