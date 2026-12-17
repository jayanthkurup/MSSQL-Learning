/* 04-simple-case-no-else.sql
   Shows:    a simple CASE, and NULL when there is no ELSE.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:11

   Run the scripts in order, in a test database.
   Everything is in the CaseDemo schema.
   Expected results are in the comments. */

SELECT OrderID, Customer, Status,
       CASE Status WHEN 'N' THEN 'New'
                   WHEN 'S' THEN 'Shipped'
                   WHEN 'C' THEN 'Cancelled'
       END AS StatusName
FROM CaseDemo.Orders
ORDER BY OrderID;
-- Expected: Finn's StatusName is NULL. No WHEN matches 'X', and a CASE
-- with no ELSE returns NULL.
GO
