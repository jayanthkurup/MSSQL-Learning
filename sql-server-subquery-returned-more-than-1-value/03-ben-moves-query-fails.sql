/* 03-ben-moves-query-fails.sql
   Shows:    Ben moves to Hull: the same query now fails.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    1:23

   Run the scripts in order, in a test database.
   Everything is in the SubDemo schema.
   Expected results are in the comments. */

INSERT INTO SubDemo.Address VALUES (4, 2, 'Hull', 1);
UPDATE SubDemo.Address SET IsCurrent = 0 WHERE AddressID = 2;

SELECT c.Name,
       (SELECT a.City FROM SubDemo.Address AS a
        WHERE a.CustomerID = c.CustomerID) AS City
FROM SubDemo.Customer AS c
ORDER BY c.CustomerID;
-- Expected: Ann Leeds, then Msg 512: Subquery returned more than 1 value.
GO
