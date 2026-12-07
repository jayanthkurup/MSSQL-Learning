/* 01-setup-sales-and-targets.sql
   Shows:    the #Sales (ten sales) and #Targets (one column per quarter) temp tables.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:15

   Creates the temp tables the other scripts use. They belong to this
   session: run 02 to 08 in the SAME query window.
   Expected results are in the comments. */

IF OBJECT_ID('tempdb..#Sales')   IS NOT NULL DROP TABLE #Sales;
IF OBJECT_ID('tempdb..#Targets') IS NOT NULL DROP TABLE #Targets;
GO
CREATE TABLE #Sales
(
    SaleID int IDENTITY(1, 1) PRIMARY KEY,
    Region varchar(10) NOT NULL,
    Qtr    char(2)     NOT NULL,
    Amount int         NOT NULL
);

INSERT INTO #Sales (Region, Qtr, Amount)
VALUES ('North', 'Q1', 100), ('North', 'Q2', 150), ('North', 'Q3', 120), ('North', 'Q4', 130),
       ('South', 'Q1',  80), ('South', 'Q1',  20), ('South', 'Q2',  90), ('South', 'Q4', 110),
       ('West',  'Q2',  70), ('West',  'Q3',  40);

CREATE TABLE #Targets
(
    Region varchar(10) NOT NULL PRIMARY KEY,
    Q1 int NULL, Q2 int NULL, Q3 int NULL, Q4 int NULL
);

INSERT INTO #Targets (Region, Q1, Q2, Q3, Q4)
VALUES ('North', 120, 150, 130, 140),
       ('South', 100, 100,  90, 120),
       ('West',  NULL, 80,  50,  60);   -- West has no Q1 target
GO
