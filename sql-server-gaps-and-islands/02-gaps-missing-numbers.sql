/* 02-gaps-missing-numbers.sql
   Shows:    missing invoice numbers as ranges.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    1:44

   Run the scripts in order, in a test database.
   Everything is in the IslandDemo schema.
   Expected results are in the comments. */

SELECT InvoiceNo + 1 AS MissingFrom, NextNo - 1 AS MissingTo
FROM (SELECT InvoiceNo,
             LEAD(InvoiceNo) OVER (ORDER BY InvoiceNo) AS NextNo
      FROM IslandDemo.Invoices) AS i
WHERE NextNo - InvoiceNo > 1;
-- Expected: 104 to 105, and 108 to 110.
GO
