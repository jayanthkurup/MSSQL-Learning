/* 05-the-real-rule.sql
   Shows:    fix it with the real rule: the current address.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    2:08

   Run the scripts in order, in a test database.
   Everything is in the SubDemo schema.
   Expected results are in the comments. */

SELECT c.Name,
       (SELECT a.City FROM SubDemo.Address AS a
        WHERE a.CustomerID = c.CustomerID AND a.IsCurrent = 1) AS City
FROM SubDemo.Customer AS c
ORDER BY c.CustomerID;
-- Expected: Ann Leeds; Ben Hull; Cat Bath.
GO
