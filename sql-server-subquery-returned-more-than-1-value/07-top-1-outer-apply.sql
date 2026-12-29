/* 07-top-1-outer-apply.sql
   Shows:    one row by a rule: OUTER APPLY with TOP (1) and ORDER BY.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    3:18

   Run the scripts in order, in a test database.
   Everything is in the SubDemo schema.
   Expected results are in the comments. */

SELECT c.Name, a.City, a.AddressID
FROM SubDemo.Customer AS c
OUTER APPLY (SELECT TOP (1) x.City, x.AddressID
             FROM SubDemo.Address AS x
             WHERE x.CustomerID = c.CustomerID
             ORDER BY x.AddressID DESC) AS a
ORDER BY c.CustomerID;
-- Expected: Ann Leeds 1; Ben Hull 4; Cat Bath 3.
GO
