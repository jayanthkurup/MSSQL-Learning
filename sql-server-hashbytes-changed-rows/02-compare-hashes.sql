/* 02-compare-hashes.sql
   Shows:    one hash per row: new, changed, or the same.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    1:44

   Run the scripts in order, in a test database.
   Everything is in the HashDemo schema.
   Expected results are in the comments. */

SELECT s.CustomerID, s.Name,
       CASE WHEN c.CustomerID IS NULL THEN 'New'
            WHEN c.RowHash <> HASHBYTES('SHA2_256', CONCAT(s.Name, '|', s.City, '|', s.Phone))
                 THEN 'Changed'
            ELSE 'Same' END AS Status
FROM HashDemo.StageCustomer AS s
LEFT JOIN HashDemo.Customer AS c ON c.CustomerID = s.CustomerID
ORDER BY s.CustomerID;
-- Expected: 1 Ann Same; 2 Ben Changed; 3 Cal Changed; 4 Dee New.
GO
