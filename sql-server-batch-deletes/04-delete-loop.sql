/* 04-delete-loop.sql
   Shows:    the loop, until nothing is left.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:54

   Run the scripts in order, in a test database.
   Everything is in the BatchDemo schema.
   Expected results are in the comments. */

SET NOCOUNT ON;
DECLARE @rows int = 1, @batches int = 0;
WHILE @rows > 0
BEGIN
    DELETE TOP (4000) FROM BatchDemo.Logs
    WHERE LoggedAt < '2024-07-19';
    SET @rows = @@ROWCOUNT;
    SET @batches += 1;
    -- WAITFOR DELAY '00:00:00.5';    -- on a busy system: let the others in
END;
SELECT @batches AS Batches, (SELECT COUNT(*) FROM BatchDemo.Logs) AS RowsLeft;
-- Expected: 26 batches (the last one finds nothing), and 400,000 rows left.
GO
