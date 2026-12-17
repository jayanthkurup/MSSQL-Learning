/* 08-evaluation-order-trap.sql
   Shows:    a WHEN guards a division row by row, but not inside an aggregate.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    5:28

   Run the scripts in order, in a test database.
   Everything is in the CaseDemo schema.
   Expected results are in the comments. */

-- Row by row, the CASE protects the division: the WHEN is tested first.
SELECT OrderID, Customer,
       CASE WHEN Qty = 0 THEN NULL ELSE Amount / Qty END AS UnitPrice
FROM CaseDemo.Orders
ORDER BY OrderID;
-- Expected: 6 rows, no error. Dana's UnitPrice is NULL.
GO

-- With an aggregate inside, it does not: the aggregate is worked out
-- over every row before the CASE is tested.
SELECT CASE WHEN MIN(Qty) = 0 THEN NULL
            ELSE MAX(Amount / Qty)
       END AS HighestUnitPrice
FROM CaseDemo.Orders;
-- Expected: an error. Msg 8134, Divide by zero error encountered.
GO

-- The fix: make the division safe inside the aggregate.
SELECT MAX(Amount / NULLIF(Qty, 0)) AS HighestUnitPrice
FROM CaseDemo.Orders;
-- Expected: 190.0000000000000 (Ann: 950 / 5)
GO
