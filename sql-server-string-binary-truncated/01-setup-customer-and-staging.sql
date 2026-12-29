/* 01-setup-customer-and-staging.sql
   Shows:    a customer table, and a staging table with wider columns.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    1:01

   Run the scripts in order, in a test database.
   Everything is in the TruncDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS TruncDemo.Customer, TruncDemo.StageCustomer;
DROP SCHEMA IF EXISTS TruncDemo;
GO
CREATE SCHEMA TruncDemo;
GO
CREATE TABLE TruncDemo.Customer
(
    CustomerID int PRIMARY KEY,
    Name       varchar(10) NOT NULL,
    City       varchar(10) NOT NULL
);
CREATE TABLE TruncDemo.StageCustomer
(
    CustomerID int PRIMARY KEY,
    Name       varchar(50) NOT NULL,
    City       varchar(50) NOT NULL
);
INSERT INTO TruncDemo.StageCustomer VALUES
    (1, 'Ann', 'London'), (2, 'Bartholomew', 'Stoke-on-Trent'),
    (3, 'Cal', 'Southampton'), (4, 'Dee', 'Bath');
GO
