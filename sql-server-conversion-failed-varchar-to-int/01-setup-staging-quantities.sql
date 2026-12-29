/* 01-setup-staging-quantities.sql
   Shows:    a staging table with quantities stored as text.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    0:57

   Run the scripts in order, in a test database.
   Everything is in the TryDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS TryDemo.Orders, TryDemo.StageOrder;
DROP SCHEMA IF EXISTS TryDemo;
GO
CREATE SCHEMA TryDemo;
GO
CREATE TABLE TryDemo.StageOrder (OrderID int PRIMARY KEY, Qty varchar(10) NULL);
INSERT INTO TryDemo.StageOrder VALUES
    (1, '5'), (2, '12'), (3, 'ten'), (4, '3.5'),
    (5, '$4'), (6, '1e3'), (7, ''), (8, NULL);
CREATE TABLE TryDemo.Orders (OrderID int PRIMARY KEY, Qty int NULL);
GO
