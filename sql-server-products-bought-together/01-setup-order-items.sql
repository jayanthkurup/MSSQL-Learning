/* 01-setup-order-items.sql
   Shows:    six orders and the products in them.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    0:59

   Run the scripts in order, in a test database.
   Everything is in the BasketDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS BasketDemo.OrderItems;
DROP SCHEMA IF EXISTS BasketDemo;
GO
CREATE SCHEMA BasketDemo;
GO
CREATE TABLE BasketDemo.OrderItems
(
    LineID  int IDENTITY PRIMARY KEY,
    OrderID int         NOT NULL,
    Product varchar(10) NOT NULL
);
INSERT INTO BasketDemo.OrderItems (OrderID, Product) VALUES
    (1, 'Pens'), (1, 'Ink'), (1, 'Paper'),
    (2, 'Pens'), (2, 'Ink'),
    (3, 'Pens'), (3, 'Paper'),
    (4, 'Ink'), (4, 'Paper'), (4, 'Tape'),
    (5, 'Pens'), (5, 'Ink'), (5, 'Tape'),
    (6, 'Pens'), (6, 'Pens'), (6, 'Ink');
GO
