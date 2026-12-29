/* 07-retry.sql
   Shows:    a loop that tries three times.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    4:35

   Run the scripts in order, in a test database.
   Everything is in the DeadDemo schema.
   Expected results are in the comments. */

DECLARE @tries int = 3;
WHILE @tries > 0
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        UPDATE DeadDemo.Accounts SET Balance -= 10 WHERE AccountID = 1;
        UPDATE DeadDemo.Accounts SET Balance += 10 WHERE AccountID = 2;
        COMMIT TRANSACTION;
        SET @tries = 0;                      -- done
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        SET @tries -= 1;
        IF ERROR_NUMBER() <> 1205 OR @tries = 0 THROW;
        WAITFOR DELAY '00:00:01';            -- a short pause, then again
    END CATCH;
END;
GO
