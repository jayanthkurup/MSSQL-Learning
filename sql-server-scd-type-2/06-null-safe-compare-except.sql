/* 06-null-safe-compare-except.sql
   Shows:    a column that allows NULL: <> misses a change, EXISTS with EXCEPT sees it.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    4:06

   Run the scripts in order, in a test database.
   Everything is in the ScdDemo schema.
   Expected results are in the comments. */

ALTER TABLE ScdDemo.DimCustomer ADD Email varchar(30) NULL;
ALTER TABLE ScdDemo.StageCustomer ADD Email varchar(30) NULL;
GO
UPDATE ScdDemo.StageCustomer SET Email = 'ben@example.com' WHERE CustomerID = 2;

SELECT s.Name, d.Email AS OldEmail, s.Email AS NewEmail,
       CASE WHEN d.Email <> s.Email THEN 'changed' ELSE 'same' END AS NotEqualTest,
       CASE WHEN EXISTS (SELECT s.Email EXCEPT SELECT d.Email)
            THEN 'changed' ELSE 'same' END AS ExceptTest
FROM ScdDemo.StageCustomer AS s
JOIN ScdDemo.DimCustomer AS d ON d.CustomerID = s.CustomerID AND d.IsCurrent = 1
ORDER BY s.CustomerID;
-- Expected: Ann same, same; Ben same (not equal test) but changed (EXISTS ... EXCEPT); Cal same, same.
GO
