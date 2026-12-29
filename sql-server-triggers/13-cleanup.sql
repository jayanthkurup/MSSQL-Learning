/* 13-cleanup.sql
   Shows:    drop the database trigger and the TriggerDemo schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    9:30

   Run the scripts in order, in a test database.
   Everything is in the TriggerDemo schema.
   Expected results are in the comments. */

DROP TRIGGER IF EXISTS trg_TriggerDemo_NoDrop ON DATABASE;
DROP TABLE IF EXISTS TriggerDemo.Products, TriggerDemo.PriceLog;
DROP SCHEMA IF EXISTS TriggerDemo;
GO
