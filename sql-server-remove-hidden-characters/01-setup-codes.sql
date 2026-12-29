/* 01-setup-codes.sql
   Shows:    clean customer codes, and codes from an import file.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    0:48

   Run the scripts in order, in a test database.
   Everything is in the HidDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS HidDemo.Customer, HidDemo.ImportOrder;
DROP SCHEMA IF EXISTS HidDemo;
GO
CREATE SCHEMA HidDemo;
GO
CREATE TABLE HidDemo.Customer (CustomerCode varchar(10) PRIMARY KEY);
INSERT INTO HidDemo.Customer VALUES
    ('C001'), ('C002'), ('C003'), ('C004'), ('C005'), ('C006');
CREATE TABLE HidDemo.ImportOrder (OrderID int PRIMARY KEY, CustomerCode varchar(12));
INSERT INTO HidDemo.ImportOrder VALUES
    (1, 'C001'), (2, 'C002 '), (3, ' C003'),
    (4, 'C004' + CHAR(160)), (5, 'C005' + CHAR(13) + CHAR(10)), (6, 'C006' + CHAR(9));
GO
