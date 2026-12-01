/* 09-cleanup.sql
   Shows:    drop the Bakery tables and schema (skip it before episode 11).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    7:21

   Run the scripts in order, in one database (a test database). They
   create real tables in a schema called Bakery; episode 11 builds on them.
   Expected results are in the comments. */

-- DROP TABLE Bakery.DailySales, Bakery.OrderLines, Bakery.Orders,
--            Bakery.Customers, Bakery.Products, Bakery.OrderLines1NF,
--            Bakery.OrderSheet;
-- DROP SCHEMA Bakery;
