/* 06-case-in-order-by.sql
   Shows:    a sort order of your own.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:21

   Run the scripts in order, in a test database.
   Everything is in the CaseDemo schema.
   Expected results are in the comments. */

SELECT OrderID, Customer, Status
FROM CaseDemo.Orders
ORDER BY CASE Status WHEN 'N' THEN 1
                     WHEN 'S' THEN 2
                     WHEN 'C' THEN 3
                     ELSE 4
         END,
         OrderID;
-- Expected: Bob, Eve (new), Ann, Chen (shipped), Dana (cancelled), Finn.
GO
