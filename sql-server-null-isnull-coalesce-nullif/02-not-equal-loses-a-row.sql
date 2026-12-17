/* 02-not-equal-loses-a-row.sql
   Shows:    WHERE Country <> 'UK' drops the customer whose country is NULL.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:50

   Run the scripts in order, in a test database.
   Everything is in the NullDemo schema.
   Expected results are in the comments. */

SELECT CustomerID, Name, Country
FROM NullDemo.Customers
WHERE Country <> 'UK'
ORDER BY CustomerID;
-- Expected: 2 rows: Bob and Eve. Chen is missing: his country is NULL,
-- and NULL <> 'UK' is not true. It is unknown.
GO
