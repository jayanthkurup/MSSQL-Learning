/* 04-as-of-a-date.sql
   Shows:    where did each customer live on 1 March?.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    2:33

   Run the scripts in order, in a test database.
   Everything is in the ScdDemo schema.
   Expected results are in the comments. */

DECLARE @AsOf date = '2026-03-01';
SELECT CustomerID, Name, City
FROM ScdDemo.DimCustomer
WHERE ValidFrom <= @AsOf AND @AsOf < ValidTo
ORDER BY CustomerID;
-- Expected: Ann London, Ben Paris.
GO
