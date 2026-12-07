/* 09-cleanup.sql
   Shows:    drop the Shop schema's objects and the schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:56

   Run the scripts in order, in a test database. Everything is in
   the Shop schema; 01 rebuilds it, so you can start again any time.
   Expected results are in the comments. */

DROP VIEW     IF EXISTS Shop.LineTotals;
DROP FUNCTION IF EXISTS Shop.LinesForOrder;
DROP FUNCTION IF EXISTS Shop.WithVat;
DROP FUNCTION IF EXISTS Shop.DaysSince;
DROP FUNCTION IF EXISTS Shop.WithVatTable;
DROP TABLE    IF EXISTS Shop.OrderLines;
DROP SCHEMA   IF EXISTS Shop;
GO
