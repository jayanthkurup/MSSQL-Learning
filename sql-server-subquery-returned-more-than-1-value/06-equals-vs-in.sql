/* 06-equals-vs-in.sql
   Shows:    in a WHERE clause, = needs one value; IN takes a list.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    2:23

   Run the scripts in order, in a test database.
   Everything is in the SubDemo schema.
   Expected results are in the comments. */

SELECT Name FROM SubDemo.Customer
WHERE CustomerID = (SELECT CustomerID FROM SubDemo.Address
                    WHERE City IN ('York', 'Leeds'));
GO
SELECT Name FROM SubDemo.Customer
WHERE CustomerID IN (SELECT CustomerID FROM SubDemo.Address
                     WHERE City IN ('York', 'Leeds'))
ORDER BY Name;
-- Expected: First query: Msg 512. With IN: Ann, Ben.
GO
