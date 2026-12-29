/* 07-index-to-skip-the-sort.sql
   Shows:    the index that the video names: on SaleDate and SaleID, including Amount.
             The running total reads the rows already in order, and the plan has no Sort.
   Requires: SQL Server 2012+ or Azure SQL (the window function; the index itself is 2005+).
   Video:    6:00 Advanced: performance and the Sort

   Run 01-setup-sample-data.sql first, in this same query window. Turn on the actual
   execution plan (Ctrl+M in SSMS) to compare the two plans. */

-- Before: the window orders by SaleDate, but the table's key is SaleID,
-- so the plan has a Sort.
SELECT SaleID, SaleDate, Amount,
       SUM(Amount) OVER (ORDER BY SaleDate, SaleID
                         ROWS UNBOUNDED PRECEDING) AS RunningTotal
FROM #Sales
ORDER BY SaleDate, SaleID;

CREATE INDEX IX_Sales_Date ON #Sales (SaleDate, SaleID) INCLUDE (Amount);

-- After: the same query reads the new index in order, and the Sort is gone.
-- Expected RunningTotal both times: 100, 250, 450, 500, 620, 700
SELECT SaleID, SaleDate, Amount,
       SUM(Amount) OVER (ORDER BY SaleDate, SaleID
                         ROWS UNBOUNDED PRECEDING) AS RunningTotal
FROM #Sales
ORDER BY SaleDate, SaleID;

DROP INDEX IX_Sales_Date ON #Sales;   -- #Sales is back as 01 made it
