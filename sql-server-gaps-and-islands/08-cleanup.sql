/* 08-cleanup.sql
   Shows:    drop the IslandDemo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:14

   Run the scripts in order, in a test database.
   Everything is in the IslandDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS IslandDemo.Invoices, IslandDemo.Logins, IslandDemo.Bookings;
DROP SCHEMA IF EXISTS IslandDemo;
GO
