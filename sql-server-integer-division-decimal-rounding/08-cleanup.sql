/* 08-cleanup.sql
   Shows:    drops the demo table and schema.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    4:43

   Run the scripts in order, in a test database.
   Everything is in the SumDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS SumDemo.Region;
DROP SCHEMA IF EXISTS SumDemo;
GO
