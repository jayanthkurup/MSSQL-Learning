/* 01-setup-orders-log-trigger.sql
   Shows:    orders, a log, and a small trigger.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:25

   Run the scripts in order, in a test database.
   Everything is in the NumberDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS NumberDemo.Orders, NumberDemo.OrderLog;
DROP TABLE IF EXISTS NumberDemo.Invoices, NumberDemo.CreditNotes, NumberDemo.Bills, NumberDemo.BillCounter;
DROP SEQUENCE IF EXISTS NumberDemo.DocumentNo;
DROP SCHEMA IF EXISTS NumberDemo;
GO
CREATE SCHEMA NumberDemo;
GO
CREATE TABLE NumberDemo.Orders
    (OrderID int IDENTITY(1,1) PRIMARY KEY, Customer varchar(20) NOT NULL);
CREATE TABLE NumberDemo.OrderLog
    (LogID int IDENTITY(500,1) PRIMARY KEY, OrderID int NOT NULL);
GO
CREATE TRIGGER NumberDemo.trg_Orders ON NumberDemo.Orders AFTER INSERT AS
    INSERT INTO NumberDemo.OrderLog (OrderID) SELECT OrderID FROM inserted;
GO
