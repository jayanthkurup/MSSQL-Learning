/* 02-searched-case.sql
   Shows:    a searched CASE: bands of small, medium and large.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:02

   Run the scripts in order, in a test database.
   Everything is in the CaseDemo schema.
   Expected results are in the comments. */

SELECT OrderID, Customer, Amount,
       CASE WHEN Amount >= 500 THEN 'large'
            WHEN Amount >= 100 THEN 'medium'
            ELSE 'small'
       END AS Band
FROM CaseDemo.Orders
ORDER BY OrderID;
-- Expected: Ann large, Bob medium, Chen small, Dana large, Eve medium,
-- Finn small.
GO
