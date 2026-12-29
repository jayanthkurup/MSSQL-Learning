/* 07-no-gaps-counter.sql
   Shows:    your own counter: no gaps, and callers wait.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    5:05

   Run the scripts in order, in a test database.
   Everything is in the NumberDemo schema.
   Expected results are in the comments. */

CREATE TABLE NumberDemo.BillCounter (LastNo int NOT NULL);
INSERT INTO NumberDemo.BillCounter (LastNo) VALUES (0);
CREATE TABLE NumberDemo.Bills (BillNo int PRIMARY KEY, Customer varchar(20) NOT NULL);
GO
DECLARE @no int;
BEGIN TRANSACTION;
UPDATE NumberDemo.BillCounter SET @no = LastNo = LastNo + 1;  -- locks the counter
INSERT INTO NumberDemo.Bills (BillNo, Customer) VALUES (@no, 'Ann');
ROLLBACK TRANSACTION;                                         -- Ann's bill is cancelled

BEGIN TRANSACTION;
UPDATE NumberDemo.BillCounter SET @no = LastNo = LastNo + 1;
INSERT INTO NumberDemo.Bills (BillNo, Customer) VALUES (@no, 'Ben');
COMMIT TRANSACTION;

SELECT BillNo, Customer FROM NumberDemo.Bills;
-- Expected: one bill, number 1. The rollback gave the number back.
GO
