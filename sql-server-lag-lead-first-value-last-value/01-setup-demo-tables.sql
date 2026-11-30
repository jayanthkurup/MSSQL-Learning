/* 01-setup-demo-tables.sql
   Shows:    the demo tables #MonthlySales (6 months) and #Orders (2 customers).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:34

   Run this first: it creates the #temp tables the other scripts use.
   Run 02-08 in the SAME query window.
   Expected results are in the comments. */

IF OBJECT_ID('tempdb..#MonthlySales') IS NOT NULL DROP TABLE #MonthlySales;
IF OBJECT_ID('tempdb..#Orders') IS NOT NULL DROP TABLE #Orders;

CREATE TABLE #MonthlySales
(
    SalesMonth date          NOT NULL PRIMARY KEY,
    Amount     decimal(10,2) NOT NULL
);

INSERT INTO #MonthlySales (SalesMonth, Amount)
VALUES ('20240101', 1200.00), ('20240201', 1500.00), ('20240301', 1350.00),
       ('20240401', 1800.00), ('20240501', 1800.00), ('20240601', 2100.00);

CREATE TABLE #Orders
(
    OrderID    int  IDENTITY(1,1) PRIMARY KEY,
    CustomerID int  NOT NULL,
    OrderDate  date NOT NULL
);

INSERT INTO #Orders (CustomerID, OrderDate)
VALUES (1, '20240105'), (1, '20240120'), (1, '20240302'),
       (2, '20240210'), (2, '20240214'), (2, '20240430');
