/* 05-openjson-rows.sql
   Shows:    a JSON list becomes rows with real types.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    3:45

   Run the scripts in order, in a test database.
   Everything is in the JsonDemo schema.
   Expected results are in the comments. */

SELECT l.Product, l.Qty, l.Price
FROM JsonDemo.Messages AS m
CROSS APPLY OPENJSON(m.Payload, '$.lines')
WITH
(
    Product varchar(30)  '$.product',
    Qty     int          '$.qty',
    Price   decimal(9,2) '$.price'
) AS l;
-- Expected: 3 rows. The bag has no quantity, so Qty is NULL.
GO
