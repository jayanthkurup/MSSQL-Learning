/* 10-cleanup.sql
   Shows:    drop the NullDemo table and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    6:25

   Run the scripts in order, in a test database.
   Everything is in the NullDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS NullDemo.Customers;
DROP SCHEMA IF EXISTS NullDemo;
GO
