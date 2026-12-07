/* 05-scalar-udf-in-where.sql
   Shows:    the same function in WHERE: called once for every row.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    3:22

   Run the scripts in order, in a test database. Everything is in
   the Shop schema; 01 rebuilds it, so you can start again any time.
   Expected results are in the comments. */

SELECT LineID, Shop.WithVat(Qty * UnitPrice) AS Gross
FROM Shop.OrderLines
WHERE Shop.WithVat(Qty * UnitPrice) > 100
ORDER BY LineID;
-- Expected (3 rows):
--   2   144.00
--   4   120.00
--   6   432.00
-- Before SQL Server 2019, the function runs once per row, the optimizer
-- can't see inside it, and the whole query gets a serial plan.
GO
