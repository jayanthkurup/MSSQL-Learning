/* 01-setup-employees.sql
   Shows:    the demo table #Employees: 7 people, 4 levels.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:16

   Run this first: it creates the #temp tables the other scripts use.
   Run 02-05 in the SAME query window.
   Expected results are in the comments. */

IF OBJECT_ID('tempdb..#Employees') IS NOT NULL DROP TABLE #Employees;

CREATE TABLE #Employees
(
    EmployeeID int         NOT NULL PRIMARY KEY,
    Name       varchar(20) NOT NULL,
    Title      varchar(20) NOT NULL,
    ManagerID  int         NULL       -- NULL = the top of the tree
);

INSERT INTO #Employees (EmployeeID, Name, Title, ManagerID)
VALUES (1, 'Maya',  'CEO',        NULL),
       (2, 'Omar',  'CTO',        1),
       (3, 'Priya', 'CFO',        1),
       (4, 'Leo',   'Dev lead',   2),
       (5, 'Nina',  'Developer',  4),
       (6, 'Raj',   'Developer',  4),
       (7, 'Sara',  'Accountant', 3);
