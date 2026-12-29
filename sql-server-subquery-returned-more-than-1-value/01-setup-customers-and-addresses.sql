/* 01-setup-customers-and-addresses.sql
   Shows:    customers, and one address each.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    0:52

   Run the scripts in order, in a test database.
   Everything is in the SubDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS SubDemo.Address, SubDemo.Customer;
DROP SCHEMA IF EXISTS SubDemo;
GO
CREATE SCHEMA SubDemo;
GO
CREATE TABLE SubDemo.Customer (CustomerID int PRIMARY KEY, Name varchar(20));
INSERT INTO SubDemo.Customer VALUES (1, 'Ann'), (2, 'Ben'), (3, 'Cat');
CREATE TABLE SubDemo.Address
(
    AddressID  int PRIMARY KEY,
    CustomerID int NOT NULL,
    City       varchar(20) NOT NULL,
    IsCurrent  bit NOT NULL
);
INSERT INTO SubDemo.Address VALUES (1, 1, 'Leeds', 1), (2, 2, 'York', 1), (3, 3, 'Bath', 1);
GO
