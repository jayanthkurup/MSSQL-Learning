/* 03-the-dimension.sql
   Shows:    Ann's old row is closed, her new row is current.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    2:08

   Run the scripts in order, in a test database.
   Everything is in the ScdDemo schema.
   Expected results are in the comments. */

SELECT CustomerKey, CustomerID, Name, City, ValidFrom, ValidTo, IsCurrent
FROM ScdDemo.DimCustomer
ORDER BY CustomerID, ValidFrom;
-- Expected: Ann London 2026-01-01 to 2026-06-01, not current; Ann Leeds from 2026-06-01, current; Ben Paris current; Cal Rome current.
GO
