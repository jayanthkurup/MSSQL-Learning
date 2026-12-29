/* 07-cleanup.sql
   Shows:    drops the demo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    6:43

   Run the scripts in order, in a test database.
   Everything is in the NewDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS NewDemo.Sales, NewDemo.Products;
DROP SCHEMA IF EXISTS NewDemo;
GO
