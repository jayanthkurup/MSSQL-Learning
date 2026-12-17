/* 01-setup-customers.sql
   Shows:    three customers and their purchases.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:35

   Run the scripts in order, in a test database.
   Everything is in the StringDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS StringDemo.Purchases, StringDemo.Customers;
DROP SCHEMA IF EXISTS StringDemo;
GO
CREATE SCHEMA StringDemo;
GO
CREATE TABLE StringDemo.Customers
(
    CustomerID int NOT NULL PRIMARY KEY,
    FirstName  varchar(30) NOT NULL,
    MiddleName varchar(30) NULL,
    LastName   varchar(30) NOT NULL,
    Interests  varchar(200) NOT NULL
);
CREATE TABLE StringDemo.Purchases
(
    CustomerID int NOT NULL,
    Product    varchar(30) NULL
);
INSERT INTO StringDemo.Customers VALUES
    (1, 'Ann',  'Marie', 'Lee',   'sql,python,excel'),
    (2, 'Ben',  NULL,    'Okoro', ' sql , excel,sql,  power bi '),
    (3, 'Cara', NULL,    'Diaz',  'python');
INSERT INTO StringDemo.Purchases VALUES
    (1, 'Laptop'), (1, 'Bag'), (1, 'Mouse'),
    (2, 'Phone'),  (2, NULL),  (3, 'Tablet'), (3, 'Case');
SELECT * FROM StringDemo.Customers;
-- Expected: 3 customers. Two have no middle name.
GO
