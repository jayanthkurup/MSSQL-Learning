/* 06-rollback.sql
   Shows:    a table variable ignores ROLLBACK; a temp table doesn't.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    5:55

   Run the scripts in order, in one query window, in a test database.
   Everything is in the HoldDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS #Log;
CREATE TABLE #Log (Step int NOT NULL);
DECLARE @Log TABLE (Step int NOT NULL);

BEGIN TRANSACTION;
    INSERT INTO #Log (Step) VALUES (1);
    INSERT INTO @Log (Step) VALUES (1);
ROLLBACK TRANSACTION;

SELECT (SELECT COUNT(*) FROM #Log) AS TempTableRows,
       (SELECT COUNT(*) FROM @Log) AS TableVariableRows;
-- Expected: 0   1
GO
