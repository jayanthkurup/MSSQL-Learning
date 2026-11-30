/* 05-days-between-orders.sql
   Shows:    PARTITION BY: days since each customer's previous order.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    4:07

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Expected DaysSincePrev: customer 1 NULL, 15, 42; customer 2 NULL, 4, 76
SELECT CustomerID, OrderDate,
       LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS PrevOrder,
       DATEDIFF(day, LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate),
                OrderDate) AS DaysSincePrev
FROM #Orders
ORDER BY CustomerID, OrderDate;
