/* 01-setup-customers.sql
   Shows:    five customers, with NULLs in country, phone, mobile and discount.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:23

   Run the scripts in order, in a test database.
   Everything is in the NullDemo schema.
   Expected results are in the comments. */

IF SCHEMA_ID('NullDemo') IS NULL EXEC('CREATE SCHEMA NullDemo');
GO
DROP TABLE IF EXISTS NullDemo.Customers;
GO
CREATE TABLE NullDemo.Customers
(
    CustomerID int          NOT NULL PRIMARY KEY,
    Name       varchar(20)  NOT NULL,
    Country    char(2)      NULL,        -- NULL: not known
    Phone      varchar(20)  NULL,
    Mobile     varchar(20)  NULL,
    Discount   decimal(5,2) NULL         -- NULL: not decided yet
);

INSERT INTO NullDemo.Customers (CustomerID, Name, Country, Phone, Mobile, Discount)
VALUES (1, 'Ann',  'UK', '020-1111', NULL,       10.00),
       (2, 'Bob',  'US', NULL,       '555-2222', NULL),
       (3, 'Chen', NULL, NULL,       NULL,        0.00),
       (4, 'Dana', 'UK', NULL,       NULL,       NULL),
       (5, 'Eve',  'US', '212-5555', '555-5555',  5.00);

SELECT COUNT(*) AS Customers FROM NullDemo.Customers;
-- Expected: 5
GO
