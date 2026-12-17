/* 09-one-return-type.sql
   Shows:    mixing text and numbers fails; make every branch the same type.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    7:00

   Run the scripts in order, in a test database.
   Everything is in the CaseDemo schema.
   Expected results are in the comments. */

SELECT OrderID, Customer,
       CASE WHEN Qty = 0 THEN 'none' ELSE Amount / Qty END AS UnitPrice
FROM CaseDemo.Orders
ORDER BY OrderID;
-- Expected: an error on Dana's row. Msg 8114, Error converting data
-- type varchar to numeric. The number outranks the text, so SQL Server
-- tries to turn 'none' into a number.
GO

SELECT OrderID, Customer,
       CASE WHEN Qty = 0 THEN 'none'
            ELSE CONVERT(varchar(20), CONVERT(decimal(8,2), Amount / Qty))
       END AS UnitPrice
FROM CaseDemo.Orders
ORDER BY OrderID;
-- Expected: 6 rows, no error: 190.00, 60.00, 40.00, none, 50.00, 25.00.
GO
