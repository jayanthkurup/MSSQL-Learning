/* 07-cleanup.sql
   Shows:    drops the demo procedures, table and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    6:32

   Run the scripts in order, in a test database.
   Everything is in the SearchDemo schema.
   Expected results are in the comments. */

SET STATISTICS IO OFF;
DROP PROCEDURE IF EXISTS SearchDemo.FindOrders, SearchDemo.FindOrdersRecompile,
                         SearchDemo.FindOrdersDynamic, SearchDemo.FindOrdersBranch;
DROP TABLE IF EXISTS SearchDemo.Orders;
DROP SCHEMA IF EXISTS SearchDemo;
GO
