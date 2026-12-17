/* 07-cleanup.sql
   Shows:    drop the PageDemo table and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    3:59

   Run the scripts in order, in a test database.
   Everything is in the PageDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS PageDemo.Orders;
DROP SCHEMA IF EXISTS PageDemo;
GO
