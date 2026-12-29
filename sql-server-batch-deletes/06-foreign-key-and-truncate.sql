/* 06-foreign-key-and-truncate.sql
   Shows:    a foreign key: index the child column; TRUNCATE is refused.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    6:07

   Run the scripts in order, in a test database.
   Everything is in the BatchDemo schema.
   Expected results are in the comments. */

CREATE TABLE BatchDemo.Senders (SenderID int NOT NULL PRIMARY KEY);
CREATE TABLE BatchDemo.Messages
    (MessageID int NOT NULL PRIMARY KEY,
     SenderID int NOT NULL REFERENCES BatchDemo.Senders (SenderID));
CREATE INDEX IX_Messages_SenderID ON BatchDemo.Messages (SenderID);
GO
TRUNCATE TABLE BatchDemo.Senders;
GO
TRUNCATE TABLE BatchDemo.Logs;      -- no foreign key points to it
SELECT COUNT(*) AS LogEntries FROM BatchDemo.Logs;
-- Expected: Msg 4712: Cannot truncate table 'BatchDemo.Senders' because it is being referenced by a FOREIGN KEY constraint. Then LogEntries 0.
GO
