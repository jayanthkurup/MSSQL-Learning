/* 07-for-json-path.sql
   Shows:    rows back to JSON, with nested objects.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:47

   Run the scripts in order, in a test database.
   Everything is in the JsonDemo schema.
   Expected results are in the comments. */

SELECT OrderID  AS [orderId],
       Product  AS [item.name],
       Qty      AS [item.qty]
FROM JsonDemo.OrderLines
ORDER BY Product
FOR JSON PATH, ROOT('orderLines');
-- Expected: one JSON text: orderLines, with 3 items.
GO
