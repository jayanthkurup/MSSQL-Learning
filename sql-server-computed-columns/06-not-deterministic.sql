/* 06-not-deterministic.sql
   Shows:    a formula with today's date cannot have an index.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:07

   Run the scripts in order, in a test database.
   Everything is in the ComputedDemo schema.
   Expected results are in the comments. */

ALTER TABLE ComputedDemo.Orders
ADD AgeInDays AS DATEDIFF(day, OrderDate, GETDATE());
GO
CREATE INDEX IX_Age ON ComputedDemo.Orders (AgeInDays);
-- Expected: error 2729: the column is non-deterministic, so it cannot have an index. The column itself is created.
GO
