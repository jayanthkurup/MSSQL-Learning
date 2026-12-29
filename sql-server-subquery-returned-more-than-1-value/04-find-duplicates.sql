/* 04-find-duplicates.sql
   Shows:    find the customers with more than one row.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    1:46

   Run the scripts in order, in a test database.
   Everything is in the SubDemo schema.
   Expected results are in the comments. */

SELECT CustomerID, COUNT(*) AS Addresses
FROM SubDemo.Address
GROUP BY CustomerID
HAVING COUNT(*) > 1;
-- Expected: CustomerID 2, 2 addresses.
GO
