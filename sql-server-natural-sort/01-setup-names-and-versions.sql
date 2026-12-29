/* 01-setup-names-and-versions.sql
   Shows:    item names and version numbers stored as text.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    0:59

   Run the scripts in order, in a test database.
   Everything is in the SortDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS SortDemo.Item, SortDemo.Release;
DROP SCHEMA IF EXISTS SortDemo;
GO
CREATE SCHEMA SortDemo;
GO
CREATE TABLE SortDemo.Item (ItemName varchar(20) PRIMARY KEY);
INSERT INTO SortDemo.Item VALUES
    ('Item1'), ('Item2'), ('Item3'), ('Item10'), ('Item20'), ('Item100');
CREATE TABLE SortDemo.Release (Version varchar(20) PRIMARY KEY);
INSERT INTO SortDemo.Release VALUES ('1.2'), ('1.9'), ('1.10'), ('2.0'), ('10.0');
GO
