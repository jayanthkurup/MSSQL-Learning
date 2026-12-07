/* 10-cleanup.sql
   Shows:    drop the Bakery tables and schema.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    7:05

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

-- DROP TABLE Bakery.OrderLines, Bakery.Orders, Bakery.Customers, Bakery.Products;
-- IF OBJECT_ID('Bakery.OrderSheet')    IS NOT NULL DROP TABLE Bakery.OrderSheet;     -- from episode 10
-- IF OBJECT_ID('Bakery.OrderLines1NF') IS NOT NULL DROP TABLE Bakery.OrderLines1NF;  -- from episode 10
-- DROP SCHEMA Bakery;
