/* 07-cleanup.sql
   Shows:    drops the demo tables and schema.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    3:54

   Run the scripts in order, in a test database.
   Everything is in the TryDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS TryDemo.Orders, TryDemo.StageOrder;
DROP SCHEMA IF EXISTS TryDemo;
GO
