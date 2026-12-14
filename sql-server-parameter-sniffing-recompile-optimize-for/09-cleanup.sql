/* 09-cleanup.sql
   Shows:    drop the SniffDemo procedures, table and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    6:08

   Run the scripts in order, in a test database, with the actual
   execution plan on (Ctrl+M). Everything is in the SniffDemo schema.
   Expected results are in the comments. */

DROP PROCEDURE IF EXISTS SniffDemo.GetOrders;
DROP PROCEDURE IF EXISTS SniffDemo.GetOrdersRecompile;
DROP PROCEDURE IF EXISTS SniffDemo.GetOrdersForBig;
DROP PROCEDURE IF EXISTS SniffDemo.GetOrdersUnknown;
DROP TABLE     IF EXISTS SniffDemo.Orders;
DROP SCHEMA    IF EXISTS SniffDemo;
GO
