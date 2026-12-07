/* 08-inline-tvf-fix.sql
   Shows:    the fix on every version: an inline TVF called with CROSS APPLY.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    4:56

   Run the scripts in order, in a test database. Everything is in
   the Shop schema; 01 rebuilds it, so you can start again any time.
   Expected results are in the comments. */

CREATE OR ALTER FUNCTION Shop.WithVatTable (@Amount decimal(12,2))
RETURNS TABLE
AS
RETURN
    SELECT CAST(@Amount * 1.20 AS decimal(12,2)) AS Gross;
GO

SELECT l.LineID, v.Gross
FROM Shop.OrderLines AS l
CROSS APPLY Shop.WithVatTable(l.Qty * l.UnitPrice) AS v
WHERE v.Gross > 100
ORDER BY l.LineID;
-- Expected (3 rows), the same as 05, but the function is
-- expanded into the query like a view:
--   2   144.00
--   4   120.00
--   6   432.00
GO
