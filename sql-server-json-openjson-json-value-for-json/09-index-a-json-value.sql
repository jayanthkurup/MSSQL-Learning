/* 09-index-a-json-value.sql
   Shows:    a computed column and an index on one value.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    6:09

   Run the scripts in order, in a test database.
   Everything is in the JsonDemo schema.
   Expected results are in the comments. */

ALTER TABLE JsonDemo.Messages
    ADD OrderID AS CAST(JSON_VALUE(Payload, '$.orderId') AS int);
CREATE INDEX IX_Messages_OrderID ON JsonDemo.Messages (OrderID);
GO
SELECT MessageID, OrderID
FROM JsonDemo.Messages
WHERE OrderID = 501;
-- Expected: 1 row. Plan: Index Seek.
GO
