/* 06-not-exists.sql
   Shows:    NOT EXISTS: the customers who have never ordered.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:47

   Run the scripts in order, in a test database.
   Everything is in the MatchDemo schema.
   Expected results are in the comments. */

SELECT c.CustomerID, c.Name
FROM MatchDemo.Customers AS c
WHERE NOT EXISTS (SELECT 1 FROM MatchDemo.Orders AS o
                  WHERE o.CustomerID = c.CustomerID)
ORDER BY c.CustomerID;
-- Expected: 2 rows: 3 Chen, 5 Eve
GO
