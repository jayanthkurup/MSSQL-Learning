/* 01-setup-customers-and-file.sql
   Shows:    yesterday's customers with a row hash, and today's file.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    1:04

   Run the scripts in order, in a test database.
   Everything is in the HashDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS HashDemo.Customer, HashDemo.StageCustomer;
DROP SCHEMA IF EXISTS HashDemo;
GO
CREATE SCHEMA HashDemo;
GO
CREATE TABLE HashDemo.Customer
(
    CustomerID int PRIMARY KEY,
    Name       varchar(10) NOT NULL,
    City       varchar(10) NOT NULL,
    Phone      varchar(10) NULL,
    RowHash    binary(32)  NULL
);
INSERT INTO HashDemo.Customer (CustomerID, Name, City, Phone)
VALUES (1, 'Ann', 'London', '0111'), (2, 'Ben', 'Paris', '0222'),
       (3, 'Cal', 'Rome', NULL);
UPDATE HashDemo.Customer
SET RowHash = HASHBYTES('SHA2_256', CONCAT(Name, '|', City, '|', Phone));

CREATE TABLE HashDemo.StageCustomer
(
    CustomerID int PRIMARY KEY, Name varchar(10) NOT NULL,
    City varchar(10) NOT NULL, Phone varchar(10) NULL
);
INSERT INTO HashDemo.StageCustomer VALUES
    (1, 'Ann', 'London', '0111'), (2, 'Ben', 'Lyon', '0222'),
    (3, 'Cal', 'Rome', '0333'), (4, 'Dee', 'Oslo', '0444');
GO
