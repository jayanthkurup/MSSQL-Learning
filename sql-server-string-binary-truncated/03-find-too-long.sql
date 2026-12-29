/* 03-find-too-long.sql
   Shows:    find every row and column that is too long.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    2:02

   Run the scripts in order, in a test database.
   Everything is in the TruncDemo schema.
   Expected results are in the comments. */

SELECT CustomerID,
       Name, LEN(Name) AS NameLen, COL_LENGTH('TruncDemo.Customer', 'Name') AS NameMax,
       City, LEN(City) AS CityLen, COL_LENGTH('TruncDemo.Customer', 'City') AS CityMax
FROM TruncDemo.StageCustomer
WHERE LEN(Name) > COL_LENGTH('TruncDemo.Customer', 'Name')
   OR LEN(City) > COL_LENGTH('TruncDemo.Customer', 'City');
-- Expected: 2 Bartholomew (11) Stoke-on-Trent (14); 3 Cal Southampton (11).
GO
