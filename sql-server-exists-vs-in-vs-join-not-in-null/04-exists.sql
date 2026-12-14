/* 04-exists.sql
   Shows:    EXISTS: one row per customer.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:49

   Run the scripts in order, in a test database.
   Everything is in the MatchDemo schema.
   Expected results are in the comments. */

SELECT c.CustomerID, c.Name
FROM MatchDemo.Customers AS c
WHERE EXISTS (SELECT 1 FROM MatchDemo.Orders AS o
              WHERE o.CustomerID = c.CustomerID)
ORDER BY c.CustomerID;
-- Expected: 3 rows: 1 Ann, 2 Bob, 4 Dana
GO
