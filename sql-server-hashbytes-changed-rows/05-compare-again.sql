/* 05-compare-again.sql
   Shows:    everything is the same now.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    2:55

   Run the scripts in order, in a test database.
   Everything is in the HashDemo schema.
   Expected results are in the comments. */

WITH Compared AS
(
    SELECT CASE WHEN c.CustomerID IS NULL THEN 'New'
                WHEN c.RowHash <> HASHBYTES('SHA2_256', CONCAT(s.Name, '|', s.City, '|', s.Phone))
                     THEN 'Changed'
                ELSE 'Same' END AS Status
    FROM HashDemo.StageCustomer AS s
    LEFT JOIN HashDemo.Customer AS c ON c.CustomerID = s.CustomerID
)
SELECT Status, COUNT(*) AS Customers
FROM Compared
GROUP BY Status;
-- Expected: Same 4.
GO
