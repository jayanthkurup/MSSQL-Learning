/* 07-ansi-warnings-off.sql
   Shows:    with ANSI_WARNINGS OFF, an insert cuts the value silently.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    4:12

   Run the scripts in order, in a test database.
   Everything is in the TruncDemo schema.
   Expected results are in the comments. */

SET ANSI_WARNINGS OFF;
INSERT INTO TruncDemo.Customer (CustomerID, Name, City)
VALUES (5, 'Eve', 'Southampton');
SET ANSI_WARNINGS ON;

SELECT CustomerID, Name, City FROM TruncDemo.Customer WHERE CustomerID = 5;
-- Expected: (1 row affected), no error; 5 Eve Southampto.
GO
