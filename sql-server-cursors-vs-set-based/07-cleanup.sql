/* 07-cleanup.sql
   Shows:    drop the LoopDemo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:06

   Run the scripts in order, in a test database.
   Everything is in the LoopDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS LoopDemo.Orders, LoopDemo.Customers;
DROP SCHEMA IF EXISTS LoopDemo;
GO
