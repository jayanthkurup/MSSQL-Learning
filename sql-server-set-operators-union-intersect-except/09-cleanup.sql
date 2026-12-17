/* 09-cleanup.sql
   Shows:    drop the SetDemo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:45

   Run the scripts in order, in a test database.
   Everything is in the SetDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS SetDemo.PricesOld;
DROP TABLE IF EXISTS SetDemo.PricesNew;
DROP SCHEMA IF EXISTS SetDemo;
GO
