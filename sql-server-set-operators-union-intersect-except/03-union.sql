/* 03-union.sql
   Shows:    UNION: stack them and remove the duplicate rows.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:21

   Run the scripts in order, in a test database.
   Everything is in the SetDemo schema.
   Expected results are in the comments. */

SELECT ProductID, Name, Price FROM SetDemo.PricesOld
UNION
SELECT ProductID, Name, Price FROM SetDemo.PricesNew
ORDER BY ProductID, Price;
-- Expected: 7 rows. Kettle, Mug and Cup appear once; Toaster twice,
-- because its two rows differ in price.
GO
