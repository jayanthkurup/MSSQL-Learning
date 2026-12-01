/* 01-setup-seating-chart.sql
   Shows:    the demo tables #Tables (4 tables) and #Guests (7 guests, 2 not seated).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:20

   Run this first: it creates the #temp tables the other scripts use.
   Run 02-08 in the SAME query window.
   Expected results are in the comments. */

IF OBJECT_ID('tempdb..#Guests') IS NOT NULL DROP TABLE #Guests;
IF OBJECT_ID('tempdb..#Tables') IS NOT NULL DROP TABLE #Tables;

CREATE TABLE #Tables
(
    TableNo int         NOT NULL PRIMARY KEY,
    Side    varchar(10) NOT NULL,   -- whose side of the family
    Seats   int         NOT NULL
);

INSERT INTO #Tables (TableNo, Side, Seats)
VALUES (1, 'Bride', 8), (2, 'Groom', 8), (3, 'Bride', 6), (4, 'Groom', 6);

CREATE TABLE #Guests
(
    GuestID  int         NOT NULL PRIMARY KEY,
    Name     varchar(20) NOT NULL,
    TableNo  int         NULL,      -- NULL = not seated yet
    RSVPDate date        NOT NULL
);

INSERT INTO #Guests (GuestID, Name, TableNo, RSVPDate)
VALUES (1, 'Asha',  1,    '20240502'), (2, 'Ben',  1,    '20240501'),
       (3, 'Chloe', 2,    '20240503'), (4, 'Dan',  2,    '20240505'),
       (5, 'Esme',  3,    '20240504'), (6, 'Finn', NULL, '20240506'),
       (7, 'Gita',  NULL, '20240507');
