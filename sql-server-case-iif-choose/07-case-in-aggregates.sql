/* 07-case-in-aggregates.sql
   Shows:    several totals in one pass.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:52

   Run the scripts in order, in a test database.
   Everything is in the CaseDemo schema.
   Expected results are in the comments. */

SELECT COUNT(*)                                             AS AllOrders,
       SUM(CASE WHEN Status = 'S' THEN Amount ELSE 0 END)   AS ShippedTotal,
       SUM(CASE WHEN Status = 'N' THEN Amount ELSE 0 END)   AS NewTotal,
       COUNT(CASE WHEN Amount >= 500 THEN 1 END)            AS LargeOrders
FROM CaseDemo.Orders;
-- Expected: 6   990.00   370.00   2
GO
