/* 09-cleanup.sql
   Shows:    drops the demo tables and schema.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    4:13

   Run the scripts in order, in a test database.
   Everything is in the SubDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS SubDemo.Address, SubDemo.Customer;
DROP SCHEMA IF EXISTS SubDemo;
GO
