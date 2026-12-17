/* 09-clean-a-messy-list.sql
   Shows:    split, trim, remove repeats, and build the list again.
   Requires: SQL Server 2017+, or Azure SQL Database / Managed Instance
   Video:    5:50

   Run the scripts in order, in a test database.
   Everything is in the StringDemo schema.
   Expected results are in the comments. */

SELECT c.FirstName, c.Interests,
       (SELECT STRING_AGG(t.Item, ',') WITHIN GROUP (ORDER BY t.Item)
        FROM (SELECT DISTINCT TRIM(s.value) AS Item
              FROM STRING_SPLIT(c.Interests, ',') AS s) AS t) AS Cleaned
FROM StringDemo.Customers AS c
ORDER BY c.CustomerID;
-- Expected for Ben: excel,power bi,sql
GO
