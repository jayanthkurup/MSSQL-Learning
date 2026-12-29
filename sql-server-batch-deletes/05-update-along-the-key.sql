/* 05-update-along-the-key.sql
   Shows:    an update that is safe to run again.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:31

   Run the scripts in order, in a test database.
   Everything is in the BatchDemo schema.
   Expected results are in the comments. */

SET NOCOUNT ON;
DECLARE @from int = 0, @last int = (SELECT MAX(LogID) FROM BatchDemo.Logs);
WHILE @from <= @last
BEGIN
    UPDATE BatchDemo.Logs SET IsSent = 1
    WHERE LogID > @from AND LogID <= @from + 4000 AND IsSent = 0;
    SET @from += 4000;
END;
SELECT IsSent, COUNT(*) AS LogEntries FROM BatchDemo.Logs GROUP BY IsSent;
-- Expected: IsSent = 1 for all rows: 400,000 after script 04.
GO
