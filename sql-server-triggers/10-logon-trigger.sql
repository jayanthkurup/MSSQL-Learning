/* 10-logon-trigger.sql
   Shows:    a logon trigger that sets a session value (and, as a comment, one that limits sessions).
   Requires: SQL Server 2016 SP1+, or Azure SQL Managed Instance (not Azure SQL Database),
             and the CONTROL SERVER permission
   Video:    6:33

   Run it on a test server of your own: a server trigger affects
   every database and every login on that server.
   Expected results are in the comments. */

CREATE OR ALTER TRIGGER trg_TriggerDemo_Logon
ON ALL SERVER FOR LOGON AS
BEGIN
    -- Keep it tiny: if this fails, the login is refused.
    IF ORIGINAL_LOGIN() = N'demo'
        EXEC sys.sp_set_session_context N'TriggerDemo', N'set at logon';
END;
GO
SELECT SESSION_CONTEXT(N'TriggerDemo') AS SetAtLogon;
-- Expected: NULL, because this session started before the trigger.
-- In a NEW query window, logged in as demo (the login the trigger checks): 'set at logon'.
GO

-- Not run in the video: a logon trigger that refuses a login. It allows
-- report_user (an existing login) three sessions and refuses the fourth. Use a test server,
-- and make sure you can reach the DAC before you create it.
-- USE master;   -- server permissions are granted in master
-- GRANT VIEW SERVER STATE TO report_user;
-- GO
-- CREATE OR ALTER TRIGGER trg_LimitSessions
-- ON ALL SERVER WITH EXECUTE AS N'report_user'
-- FOR LOGON AS
-- BEGIN
--     IF ORIGINAL_LOGIN() = N'report_user'
--        AND (SELECT COUNT(*) FROM sys.dm_exec_sessions
--             WHERE is_user_process = 1
--               AND original_login_name = N'report_user') > 3
--         ROLLBACK;   -- the fourth session is refused
-- END;
-- GO
-- DROP TRIGGER trg_LimitSessions ON ALL SERVER;   -- when the test is over
