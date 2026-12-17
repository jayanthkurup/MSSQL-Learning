/* 07-concat-ws.sql
   Shows:    the plus sign, CONCAT and CONCAT_WS on missing values.
   Requires: SQL Server 2017+, or Azure SQL Database / Managed Instance
   Video:    4:52

   Run the scripts in order, in a test database.
   Everything is in the StringDemo schema.
   Expected results are in the comments. */

SELECT FirstName + ' ' + MiddleName + ' ' + LastName AS WithPlus,
       CONCAT(FirstName, ' ', MiddleName, ' ', LastName) AS WithConcat,
       CONCAT_WS(' ', FirstName, MiddleName, LastName) AS WithConcatWs
FROM StringDemo.Customers
ORDER BY CustomerID;
-- Expected: WithPlus is NULL for Ben and Cara.
GO
