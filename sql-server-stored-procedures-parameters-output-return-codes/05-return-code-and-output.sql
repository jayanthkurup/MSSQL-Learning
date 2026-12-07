/* 05-return-code-and-output.sql
   Shows:    capture the return code and the OUTPUT value at the call.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:53

   Run the scripts in order, in a test database. One call in 06 fails
   ON PURPOSE; the comment above it says which error to expect.
   Expected results are in the comments. */

DECLARE @rc int, @lines int;
EXEC @rc = Bakery.AddOrder @OrderID = 3001, @ProductID = 1, @Qty = 2,
                           @LineCount = @lines OUTPUT;
SELECT @rc AS ReturnCode, @lines AS LineCount;   -- Expected: 0, 1
GO
-- The same order again. Expected: ReturnCode 1, LineCount NULL. The
-- procedure returned before setting @LineCount, so check the return
-- code before trusting an OUTPUT value.
DECLARE @rc int, @lines int;
EXEC @rc = Bakery.AddOrder @OrderID = 3001, @ProductID = 1, @Qty = 2,
                           @LineCount = @lines OUTPUT;
SELECT @rc AS ReturnCode, @lines AS LineCount;
GO
