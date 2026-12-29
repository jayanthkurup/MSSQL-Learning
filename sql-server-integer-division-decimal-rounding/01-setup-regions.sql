/* 01-setup-regions.sql
   Shows:    a region table with integer orders and returns.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    0:59

   Run the scripts in order, in a test database.
   Everything is in the SumDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS SumDemo.Region;
DROP SCHEMA IF EXISTS SumDemo;
GO
CREATE SCHEMA SumDemo;
GO
CREATE TABLE SumDemo.Region
(
    RegionName varchar(10) PRIMARY KEY,
    Orders     int NOT NULL,
    Returns    int NOT NULL
);
INSERT INTO SumDemo.Region VALUES ('North', 8, 3), ('South', 7, 0), ('East', 0, 0);
GO
