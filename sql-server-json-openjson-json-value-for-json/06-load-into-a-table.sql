/* 06-load-into-a-table.sql
   Shows:    insert the rows into a normal table.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:14

   Run the scripts in order, in a test database.
   Everything is in the JsonDemo schema.
   Expected results are in the comments. */

INSERT INTO JsonDemo.OrderLines (OrderID, Product, Qty, Price)
SELECT JSON_VALUE(m.Payload, '$.orderId'), l.Product, ISNULL(l.Qty, 1), l.Price
FROM JsonDemo.Messages AS m
CROSS APPLY OPENJSON(m.Payload, '$.lines')
WITH
(
    Product varchar(30)  '$.product',
    Qty     int          '$.qty',
    Price   decimal(9,2) '$.price'
) AS l;

SELECT * FROM JsonDemo.OrderLines;
-- Expected: the same 3 rows, with quantity 1 for the bag.
GO
