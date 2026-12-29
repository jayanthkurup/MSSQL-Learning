/* 07-cleanup.sql
   Shows:    drops the demo tables and schema.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    4:18

   Run the scripts in order, in a test database.
   Everything is in the HashDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS HashDemo.Customer, HashDemo.StageCustomer;
DROP SCHEMA IF EXISTS HashDemo;
GO
