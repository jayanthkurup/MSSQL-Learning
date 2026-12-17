/* 04-reuse-a-calculation.sql
   Shows:    CROSS APPLY (VALUES ...): name a calculation once and reuse it.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:47

   Run the scripts in order, in a test database.
   Everything is in the ApplyDemo schema.
   Expected results are in the comments. */

SELECT o.OrderID, calc.Amount, tax.Tax, calc.Amount + tax.Tax AS Total
FROM ApplyDemo.Orders AS o
CROSS APPLY (VALUES (o.Quantity * o.UnitPrice)) AS calc (Amount)
CROSS APPLY (VALUES (CAST(calc.Amount * 0.20 AS decimal(10,2)))) AS tax (Tax)
WHERE calc.Amount >= 90
ORDER BY calc.Amount DESC, o.OrderID;
-- Expected: 3 rows:
--   4   120.00   24.00   144.00
--   5   100.00   20.00   120.00
--   2    90.00   18.00   108.00
GO
