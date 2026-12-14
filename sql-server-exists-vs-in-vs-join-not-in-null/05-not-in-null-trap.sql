/* 05-not-in-null-trap.sql
   Shows:    NOT IN against a list that contains a NULL: no rows.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:15

   Run the scripts in order, in a test database.
   Everything is in the MatchDemo schema.
   Expected results are in the comments. */

SELECT c.CustomerID, c.Name
FROM MatchDemo.Customers AS c
WHERE c.CustomerID NOT IN (SELECT o.CustomerID FROM MatchDemo.Orders AS o)
ORDER BY c.CustomerID;
-- Expected: 0 rows, although Chen and Eve have never ordered.
-- The list contains a NULL, so "not in the list" is never true.
GO
