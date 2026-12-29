/* 05-window-clause.sql
   Shows:    one window, three functions.
   Requires: SQL Server 2022+, or Azure SQL Database / Managed Instance
   Video:    3:37

   Run the scripts in order, in a test database.
   Everything is in the NewDemo schema.
   Expected results are in the comments. */

SELECT SaleDate, Amount,
       SUM(Amount) OVER w AS RunningTotal,
       AVG(Amount * 1.0) OVER w AS RunningAverage,
       COUNT(*)    OVER w AS Days
FROM NewDemo.Sales
WINDOW w AS (ORDER BY SaleDate ROWS UNBOUNDED PRECEDING)
ORDER BY SaleDate;
-- Expected: running total 100, 150, 220, 250; running average 100, 75, 73.33, 62.5.
GO
