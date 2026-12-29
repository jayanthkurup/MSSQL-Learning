/* 01-setup-dimension-and-file.sql
   Shows:    a customer dimension with history columns, and today's file.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    1:01

   Run the scripts in order, in a test database.
   Everything is in the ScdDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS ScdDemo.DimCustomer, ScdDemo.StageCustomer;
DROP SCHEMA IF EXISTS ScdDemo;
GO
CREATE SCHEMA ScdDemo;
GO
CREATE TABLE ScdDemo.DimCustomer
(
    CustomerKey int IDENTITY PRIMARY KEY,
    CustomerID  int         NOT NULL,
    Name        varchar(10) NOT NULL,
    City        varchar(10) NOT NULL,
    ValidFrom   date        NOT NULL,
    ValidTo     date        NOT NULL,
    IsCurrent   bit         NOT NULL
);
CREATE UNIQUE INDEX OneCurrentRow ON ScdDemo.DimCustomer (CustomerID)
    WHERE IsCurrent = 1;
INSERT INTO ScdDemo.DimCustomer (CustomerID, Name, City, ValidFrom, ValidTo, IsCurrent)
VALUES (1, 'Ann', 'London', '2026-01-01', '9999-12-31', 1),
       (2, 'Ben', 'Paris',  '2026-01-01', '9999-12-31', 1);

CREATE TABLE ScdDemo.StageCustomer
(
    CustomerID int PRIMARY KEY, Name varchar(10) NOT NULL, City varchar(10) NOT NULL
);
INSERT INTO ScdDemo.StageCustomer VALUES
    (1, 'Ann', 'Leeds'), (2, 'Ben', 'Paris'), (3, 'Cal', 'Rome');
GO
