/* 02-the-load.sql
   Shows:    close the changed rows, insert new ones, in one transaction.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    1:37

   Run the scripts in order, in a test database.
   Everything is in the ScdDemo schema.
   Expected results are in the comments. */

DECLARE @LoadDate date = '2026-06-01';
SET XACT_ABORT ON;
BEGIN TRANSACTION;

UPDATE d SET ValidTo = @LoadDate, IsCurrent = 0
FROM ScdDemo.DimCustomer AS d
JOIN ScdDemo.StageCustomer AS s ON s.CustomerID = d.CustomerID
WHERE d.IsCurrent = 1 AND d.City <> s.City;

INSERT INTO ScdDemo.DimCustomer (CustomerID, Name, City, ValidFrom, ValidTo, IsCurrent)
SELECT s.CustomerID, s.Name, s.City, @LoadDate, '9999-12-31', 1
FROM ScdDemo.StageCustomer AS s
WHERE NOT EXISTS (SELECT 1 FROM ScdDemo.DimCustomer AS d
                  WHERE d.CustomerID = s.CustomerID AND d.IsCurrent = 1);
COMMIT;
-- Expected: (1 row affected) then (2 rows affected).
GO
