/* 02-join-repeats-rows.sql
   Shows:    a JOIN returns one row for each match: six rows for three customers.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:59

   Run the scripts in order, in a test database.
   Everything is in the MatchDemo schema.
   Expected results are in the comments. */

SELECT c.CustomerID, c.Name
FROM MatchDemo.Customers AS c
JOIN MatchDemo.Orders AS o ON o.CustomerID = c.CustomerID
ORDER BY c.CustomerID;
-- Expected: 6 rows, not 3: Ann twice, Bob three times, Dana once.
-- A join returns one row per MATCH, not one per customer.
GO
