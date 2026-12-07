/* 04-scalar-udf.sql
   Shows:    a scalar function in SELECT.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    2:52

   Run the scripts in order, in a test database. Everything is in
   the Shop schema; 01 rebuilds it, so you can start again any time.
   Expected results are in the comments. */

CREATE OR ALTER FUNCTION Shop.WithVat (@Amount decimal(12,2))
RETURNS decimal(12,2)
AS
BEGIN
    RETURN @Amount * 1.20;    -- add 20% VAT
END;
GO

SELECT LineID, Qty * UnitPrice AS Net,
       Shop.WithVat(Qty * UnitPrice) AS Gross
FROM Shop.OrderLines
ORDER BY LineID;
-- Expected (6 rows):
--   1    50.00    60.00
--   2   120.00   144.00
--   3    47.50    57.00
--   4   100.00   120.00
--   5    80.00    96.00
--   6   360.00   432.00
GO
