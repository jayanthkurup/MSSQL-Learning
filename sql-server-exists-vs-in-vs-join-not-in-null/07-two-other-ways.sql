/* 07-two-other-ways.sql
   Shows:    NOT IN with the NULLs filtered out, and LEFT JOIN ... IS NULL.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:33

   Run the scripts in order, in a test database.
   Everything is in the MatchDemo schema.
   Expected results are in the comments. */

-- (a) NOT IN, with the NULLs taken out of the list
SELECT c.CustomerID, c.Name
FROM MatchDemo.Customers AS c
WHERE c.CustomerID NOT IN (SELECT o.CustomerID FROM MatchDemo.Orders AS o
                           WHERE o.CustomerID IS NOT NULL)
ORDER BY c.CustomerID;

-- (b) LEFT JOIN, keeping the customers with no match
SELECT c.CustomerID, c.Name
FROM MatchDemo.Customers AS c
LEFT JOIN MatchDemo.Orders AS o ON o.CustomerID = c.CustomerID
WHERE o.OrderID IS NULL
ORDER BY c.CustomerID;
-- Expected: 2 rows from each: 3 Chen, 5 Eve
GO
