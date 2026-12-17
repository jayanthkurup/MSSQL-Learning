/* 01-setup-message.sql
   Shows:    one JSON message in a table, with an ISJSON check.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:36

   Run the scripts in order, in a test database.
   Everything is in the JsonDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS JsonDemo.OrderLines, JsonDemo.Messages;
DROP SCHEMA IF EXISTS JsonDemo;
GO
CREATE SCHEMA JsonDemo;
GO
CREATE TABLE JsonDemo.Messages
(
    MessageID int NOT NULL PRIMARY KEY,
    Payload   nvarchar(max) NOT NULL
        CONSTRAINT CK_Messages_Payload CHECK (ISJSON(Payload) = 1)
);
CREATE TABLE JsonDemo.OrderLines
(
    OrderID int NOT NULL, Product varchar(30) NOT NULL,
    Qty     int NULL,     Price   decimal(9,2) NULL
);
INSERT INTO JsonDemo.Messages VALUES (1, N'{
  "orderId": 501,
  "customer": { "name": "Ann", "city": "Madrid" },
  "lines": [
    { "product": "Laptop", "qty": 1, "price": 900.00 },
    { "product": "Mouse",  "qty": 2, "price": 15.50 },
    { "product": "Bag",    "price": 40.00 }
  ]
}');
SELECT * FROM JsonDemo.Messages;
GO
