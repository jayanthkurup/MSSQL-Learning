/* 04-load-what-changed.sql
   Shows:    update the changed rows, insert the new ones, in one transaction.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    2:34

   Run the scripts in order, in a test database.
   Everything is in the HashDemo schema.
   Expected results are in the comments. */

SET XACT_ABORT ON;
BEGIN TRANSACTION;

UPDATE c SET Name = s.Name, City = s.City, Phone = s.Phone,
             RowHash = HASHBYTES('SHA2_256', CONCAT(s.Name, '|', s.City, '|', s.Phone))
FROM HashDemo.Customer AS c
JOIN HashDemo.StageCustomer AS s ON s.CustomerID = c.CustomerID
WHERE c.RowHash <> HASHBYTES('SHA2_256', CONCAT(s.Name, '|', s.City, '|', s.Phone));

INSERT INTO HashDemo.Customer (CustomerID, Name, City, Phone, RowHash)
SELECT s.CustomerID, s.Name, s.City, s.Phone,
       HASHBYTES('SHA2_256', CONCAT(s.Name, '|', s.City, '|', s.Phone))
FROM HashDemo.StageCustomer AS s
WHERE NOT EXISTS (SELECT 1 FROM HashDemo.Customer AS c
                  WHERE c.CustomerID = s.CustomerID);
COMMIT;
-- Expected: (2 rows affected) then (1 row affected).
GO
