/* 03-in.sql
   Shows:    IN: one row per customer.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:30

   Run the scripts in order, in a test database.
   Everything is in the MatchDemo schema.
   Expected results are in the comments. */

SELECT c.CustomerID, c.Name
FROM MatchDemo.Customers AS c
WHERE c.CustomerID IN (SELECT o.CustomerID FROM MatchDemo.Orders AS o)
ORDER BY c.CustomerID;
-- Expected: 3 rows: 1 Ann, 2 Bob, 4 Dana
GO
