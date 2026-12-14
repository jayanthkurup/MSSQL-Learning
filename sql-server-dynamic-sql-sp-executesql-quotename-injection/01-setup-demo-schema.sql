/* 01-setup-demo-schema.sql
   Shows:    the DynSqlDemo schema: customers, staff salaries and sales.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:38

   Run each script as one batch, in a test database. Everything is in
   the DynSqlDemo schema, and nothing outside it is ever changed.
   Expected results are in the comments. */

IF SCHEMA_ID('DynSqlDemo') IS NULL EXEC('CREATE SCHEMA DynSqlDemo');
GO
DROP TABLE IF EXISTS DynSqlDemo.Customers;
DROP TABLE IF EXISTS DynSqlDemo.Staff;
DROP TABLE IF EXISTS DynSqlDemo.Sales;
GO
CREATE TABLE DynSqlDemo.Customers
(
    CustomerID int          NOT NULL PRIMARY KEY,
    Name       nvarchar(50) NOT NULL,
    Country    char(2)      NOT NULL
);
INSERT INTO DynSqlDemo.Customers (CustomerID, Name, Country)
VALUES (1, N'Ann', 'UK'), (2, N'Bob', 'US'), (3, N'Chen', 'SG'), (4, N'Dana', 'US'), (5, N'Eve', 'UK');

CREATE TABLE DynSqlDemo.Staff          -- data the search must never show
(
    Name   nvarchar(50) NOT NULL,
    Salary int          NOT NULL
);
INSERT INTO DynSqlDemo.Staff (Name, Salary) VALUES (N'Rita', 85000), (N'Sam', 62000);

CREATE TABLE DynSqlDemo.Sales
(
    Region varchar(10) NOT NULL,
    Qtr    char(2)     NOT NULL,
    Amount int         NOT NULL
);
INSERT INTO DynSqlDemo.Sales (Region, Qtr, Amount)
VALUES ('North', 'Q1', 100), ('North', 'Q2', 150), ('North', 'Q3', 120), ('North', 'Q4', 130),
       ('South', 'Q1',  80), ('South', 'Q1',  20), ('South', 'Q2',  90), ('South', 'Q4', 110),
       ('West',  'Q2',  70), ('West',  'Q3',  40), ('East',  'Q1',  60);
GO
