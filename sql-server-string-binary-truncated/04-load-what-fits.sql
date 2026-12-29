/* 04-load-what-fits.sql
   Shows:    load the rows that fit.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    2:37

   Run the scripts in order, in a test database.
   Everything is in the TruncDemo schema.
   Expected results are in the comments. */

INSERT INTO TruncDemo.Customer (CustomerID, Name, City)
SELECT CustomerID, Name, City
FROM TruncDemo.StageCustomer
WHERE LEN(Name) <= COL_LENGTH('TruncDemo.Customer', 'Name')
  AND LEN(City) <= COL_LENGTH('TruncDemo.Customer', 'City');

SELECT CustomerID, Name, City FROM TruncDemo.Customer ORDER BY CustomerID;
-- Expected: 1 Ann London; 4 Dee Bath.
GO
