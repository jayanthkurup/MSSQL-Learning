/* 01-setup-invoices-logins-bookings.sql
   Shows:    three small tables.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:15

   Run the scripts in order, in a test database.
   Everything is in the IslandDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS IslandDemo.Invoices, IslandDemo.Logins, IslandDemo.Bookings;
DROP SCHEMA IF EXISTS IslandDemo;
GO
CREATE SCHEMA IslandDemo;
GO
CREATE TABLE IslandDemo.Invoices (InvoiceNo int NOT NULL PRIMARY KEY);
INSERT INTO IslandDemo.Invoices VALUES (101), (102), (103), (106), (107), (111);

CREATE TABLE IslandDemo.Logins (Person varchar(10) NOT NULL, LoginDate date NOT NULL);
INSERT INTO IslandDemo.Logins VALUES
    ('Ann', '2026-03-01'), ('Ann', '2026-03-02'), ('Ann', '2026-03-03'),
    ('Ann', '2026-03-06'), ('Ann', '2026-03-07'),
    ('Ben', '2026-03-02'), ('Ben', '2026-03-02'), ('Ben', '2026-03-03'),
    ('Ben', '2026-03-04'), ('Ben', '2026-03-05');

CREATE TABLE IslandDemo.Bookings (StartDate date NOT NULL, EndDate date NOT NULL);
INSERT INTO IslandDemo.Bookings VALUES
    ('2026-04-01', '2026-04-10'), ('2026-04-03', '2026-04-05'),
    ('2026-04-08', '2026-04-14'), ('2026-04-20', '2026-04-25');
GO
