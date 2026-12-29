/* 01-setup-logs.sql
   Shows:    500,000 log entries, 100,000 of them old.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:18

   Run the scripts in order, in a test database.
   Everything is in the BatchDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS BatchDemo.Messages, BatchDemo.Senders, BatchDemo.Logs;
DROP SCHEMA IF EXISTS BatchDemo;
GO
CREATE SCHEMA BatchDemo;
GO
CREATE TABLE BatchDemo.Logs
    (LogID int NOT NULL PRIMARY KEY, LoggedAt date NOT NULL, IsSent bit NOT NULL, Note char(100) NOT NULL);
INSERT INTO BatchDemo.Logs
SELECT n, DATEADD(day, (n - 1) / 500, '2024-01-01'), 0, 'some text'
FROM (SELECT TOP (500000) CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS int) AS n
      FROM sys.all_columns AS a CROSS JOIN sys.all_columns AS b) AS t;
CREATE INDEX IX_Logs_LoggedAt ON BatchDemo.Logs (LoggedAt);
GO
