/* 07-cleanup.sql
   Shows:    drop the HoldDemo table and schema, and the temp tables.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    5:55

   Run the scripts in order, in one query window, in a test database.
   Everything is in the HoldDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS #Totals;
DROP TABLE IF EXISTS #Log;
DROP PROCEDURE IF EXISTS HoldDemo.BigCustomerOrders;
DROP TABLE IF EXISTS HoldDemo.Orders;
DROP SCHEMA IF EXISTS HoldDemo;
GO
