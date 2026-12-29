/* 06-cleanup.sql
   Shows:    drops the demo tables and schema.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    3:38

   Run the scripts in order, in a test database.
   Everything is in the HidDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS HidDemo.Customer, HidDemo.ImportOrder;
DROP SCHEMA IF EXISTS HidDemo;
GO
