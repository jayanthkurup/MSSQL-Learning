/* 09-cleanup.sql
   Shows:    drop the ConvDemo table and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    5:37

   Run the scripts in order, in a test database.
   Everything is in the ConvDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS ConvDemo.Customers;
DROP SCHEMA IF EXISTS ConvDemo;
GO
