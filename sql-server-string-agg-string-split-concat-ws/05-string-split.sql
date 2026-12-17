/* 05-string-split.sql
   Shows:    one list becomes many rows, and a list as a parameter.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    3:50

   Run the scripts in order, in a test database.
   Everything is in the StringDemo schema.
   Expected results are in the comments. */

SELECT c.FirstName, s.value
FROM StringDemo.Customers AS c
CROSS APPLY STRING_SPLIT(c.Interests, ',') AS s
WHERE c.CustomerID = 1;
-- Expected: 3 rows, one for each interest.

DECLARE @ids varchar(50) = '1,3';
SELECT CustomerID, FirstName
FROM StringDemo.Customers
WHERE CustomerID IN (SELECT value FROM STRING_SPLIT(@ids, ','));
-- Expected: Ann and Cara.
GO
