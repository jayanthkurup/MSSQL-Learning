/* 08-cleanup.sql
   Shows:    drops the demo tables and schema.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    4:33

   Run the scripts in order, in a test database.
   Everything is in the TruncDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS TruncDemo.Customer, TruncDemo.StageCustomer;
DROP SCHEMA IF EXISTS TruncDemo;
GO
