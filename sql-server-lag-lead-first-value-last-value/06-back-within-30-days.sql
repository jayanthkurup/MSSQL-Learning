/* 06-back-within-30-days.sql
   Shows:    use case: customers who came back within 30 days (filter in a CTE).
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    4:41

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- A window function can't go in WHERE, so compute it in a CTE first.
-- Expected 2 rows: customer 1 on 2024-01-20 (15 days), customer 2 on 2024-02-14 (4 days)
WITH Gaps AS
(
    SELECT CustomerID, OrderDate,
           DATEDIFF(day, LAG(OrderDate) OVER (PARTITION BY CustomerID
                                              ORDER BY OrderDate),
                    OrderDate) AS DaysSincePrev
    FROM #Orders
)
SELECT CustomerID, OrderDate, DaysSincePrev
FROM Gaps
WHERE DaysSincePrev <= 30
ORDER BY CustomerID, OrderDate;
