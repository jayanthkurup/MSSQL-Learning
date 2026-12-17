/* 06-cleanup.sql
   Shows:    drop the ApplyDemo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    3:32

   Run the scripts in order, in a test database.
   Everything is in the ApplyDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS ApplyDemo.Orders;
DROP TABLE IF EXISTS ApplyDemo.Customers;
DROP TABLE IF EXISTS ApplyDemo.QuarterlySales;
DROP SCHEMA IF EXISTS ApplyDemo;
GO
