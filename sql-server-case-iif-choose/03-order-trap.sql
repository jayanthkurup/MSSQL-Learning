/* 03-order-trap.sql
   Shows:    the first WHEN that is true wins: no order is 'large'.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:32

   Run the scripts in order, in a test database.
   Everything is in the CaseDemo schema.
   Expected results are in the comments. */

SELECT OrderID, Customer, Amount,
       CASE WHEN Amount >= 100 THEN 'medium'
            WHEN Amount >= 500 THEN 'large'
            ELSE 'small'
       END AS Band
FROM CaseDemo.Orders
ORDER BY OrderID;
-- Expected: no order is 'large'. Ann and Dana are 'medium', because
-- 950 and 600 pass the first test and the second is never reached.
GO
