/* 10-index-and-nullif.sql
   Shows:    two things the video names: an index on CustomerID and OrderDate, so the
             window in 05 reads the rows in order without a Sort; and NULLIF around the
             divisor, so a previous value of zero gives NULL instead of an error.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    7:58 (the index) and 10:14 (NULLIF)

   Run 01-setup-demo-tables.sql first, in the same query window. Turn on the actual
   execution plan (Ctrl+M in SSMS): 05 has a Sort, the first query here doesn't.
   Expected results are in the comments. */

-- 1. An index on the window's PARTITION BY and ORDER BY columns.
CREATE INDEX IX_Orders_Customer_Date ON #Orders (CustomerID, OrderDate);

-- Expected DaysSincePrev: customer 1 NULL, 15, 42; customer 2 NULL, 4, 76
SELECT CustomerID, OrderDate,
       LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS PrevOrder,
       DATEDIFF(day, LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate),
                OrderDate) AS DaysSincePrev
FROM #Orders
ORDER BY CustomerID, OrderDate;

DROP INDEX IX_Orders_Customer_Date ON #Orders;   -- #Orders is back as 01 made it

-- 2. With a default of 0, January's previous amount is 0: NULLIF turns it into
-- NULL, so January's percent change is NULL instead of a divide-by-zero error.
-- Expected PctChange: NULL, 25.0, -10.0, 33.3, 0.0, 16.7
SELECT SalesMonth, Amount,
       CAST(100.0 * (Amount - LAG(Amount, 1, 0) OVER (ORDER BY SalesMonth))
            / NULLIF(LAG(Amount, 1, 0) OVER (ORDER BY SalesMonth), 0) AS decimal(5,1)) AS PctChange
FROM #MonthlySales
ORDER BY SalesMonth;
