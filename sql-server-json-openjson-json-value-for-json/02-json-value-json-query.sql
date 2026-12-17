/* 02-json-value-json-query.sql
   Shows:    read single values, and a whole object.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    2:12

   Run the scripts in order, in a test database.
   Everything is in the JsonDemo schema.
   Expected results are in the comments. */

SELECT JSON_VALUE(Payload, '$.orderId')       AS OrderID,
       JSON_VALUE(Payload, '$.customer.name') AS Customer,
       JSON_VALUE(Payload, '$.lines[0].product') AS FirstProduct,
       JSON_QUERY(Payload, '$.customer')      AS CustomerObject
FROM JsonDemo.Messages;
-- Expected: 501   Ann   Laptop   the whole customer object, as JSON
GO
