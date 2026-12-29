/* 02-scalar-subquery-works.sql
   Shows:    a scalar subquery: one city per customer, so it works.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    1:09

   Run the scripts in order, in a test database.
   Everything is in the SubDemo schema.
   Expected results are in the comments. */

SELECT c.Name,
       (SELECT a.City FROM SubDemo.Address AS a
        WHERE a.CustomerID = c.CustomerID) AS City
FROM SubDemo.Customer AS c
ORDER BY c.CustomerID;
-- Expected: Ann Leeds; Ben York; Cat Bath.
GO
