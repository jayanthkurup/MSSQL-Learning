/* 01-setup-customers.sql
   Shows:    100,000 customers; three text columns, two collations, three indexes.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:37

   Run the scripts in order, in a test database.
   Everything is in the ConvDemo schema.
   Expected results are in the comments. */

IF SCHEMA_ID('ConvDemo') IS NULL EXEC('CREATE SCHEMA ConvDemo');
GO
DROP TABLE IF EXISTS ConvDemo.Customers;
GO
CREATE TABLE ConvDemo.Customers
(
    CustomerID int NOT NULL PRIMARY KEY,
    AccountNo  varchar(20) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
    AccountWin varchar(20) COLLATE Latin1_General_100_CI_AS     NOT NULL,
    BadgeNo    varchar(20) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL
);

INSERT INTO ConvDemo.Customers (CustomerID, AccountNo, AccountWin, BadgeNo)
SELECT n, CONCAT('AC', n), CONCAT('AC', n), CONCAT('00', n)
FROM (SELECT TOP (100000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
      FROM sys.all_columns AS a CROSS JOIN sys.all_columns AS b) AS t;

CREATE INDEX IX_AccountNo  ON ConvDemo.Customers (AccountNo);
CREATE INDEX IX_AccountWin ON ConvDemo.Customers (AccountWin);
CREATE INDEX IX_BadgeNo    ON ConvDemo.Customers (BadgeNo);

SELECT COUNT(*) AS Customers FROM ConvDemo.Customers;
-- Expected: 100000
GO
SET STATISTICS IO ON;
GO
