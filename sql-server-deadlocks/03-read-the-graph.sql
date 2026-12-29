/* 03-read-the-graph.sql
   Shows:    the last deadlock, from the system_health session.
   Requires: SQL Server 2012+, or Azure SQL Managed Instance (not Azure SQL Database)
   Video:    2:07

   Run the scripts in order, in a test database.
   Everything is in the DeadDemo schema.
   Expected results are in the comments. */

DECLARE @graph xml =
(
    SELECT CAST(t.target_data AS xml).query('(//event[@name="xml_deadlock_report"])[last()]')
    FROM sys.dm_xe_sessions AS s
    JOIN sys.dm_xe_session_targets AS t ON t.event_session_address = s.address
    WHERE s.name = 'system_health' AND t.target_name = 'ring_buffer'
);
-- Who took part, and what were they running?
SELECT p.value('@spid', 'int') AS SessionID,
       IIF(p.value('@id', 'varchar(40)') = v.value('@id', 'varchar(40)'), 'stopped', 'finished') AS Result,
       p.value('(executionStack/frame/@line)[1]', 'int') AS WaitingAtLine, p.value('(inputbuf)[1]', 'nvarchar(500)') AS Batch
FROM @graph.nodes('//victimProcess') AS a(v)
CROSS APPLY @graph.nodes('//process-list/process') AS b(p);

-- Who held which lock, and who wanted it?
SELECT k.value('@objectname', 'varchar(60)') AS TableName,
       k.value('let $i := (owner-list/owner/@id)[1] return (//process[@id = $i]/@spid)[1]', 'int') AS HeldBy,
       k.value('(owner-list/owner/@mode)[1]', 'varchar(5)') AS HeldLock,
       k.value('let $i := (waiter-list/waiter/@id)[1] return (//process[@id = $i]/@spid)[1]', 'int') AS WantedBy,
       k.value('(waiter-list/waiter/@mode)[1]', 'varchar(5)') AS WantedLock
FROM @graph.nodes('//keylock') AS c(k);
-- In SSMS, run SELECT @graph, open the XML, keep only the <deadlock> part,
-- and save it as a file with the ending .xdl to see it as a picture.
GO
