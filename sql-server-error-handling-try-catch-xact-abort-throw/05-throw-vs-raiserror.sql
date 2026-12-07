/* 05-throw-vs-raiserror.sql
   Shows:    THROW re-raises the original error, RAISERROR doesn't; raising your own errors.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    4:55

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

-- RAISERROR can't re-raise the original error: the caller gets Msg 50000.
-- (RAISERROR reads @msg as a printf-style format: a % in it would be misread.
-- The safe form is RAISERROR('%s', 16, 1, @msg).)
BEGIN TRY
    INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty) VALUES (2001, 1, 0);
END TRY
BEGIN CATCH
    DECLARE @msg nvarchar(2048) = ERROR_MESSAGE();
    RAISERROR(@msg, 16, 1);   -- Expected: Msg 50000, with 547's text
END CATCH;
GO
-- THROW with no arguments re-raises it unchanged: Msg 547.
BEGIN TRY
    INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty) VALUES (2001, 1, 0);
END TRY
BEGIN CATCH
    THROW;                    -- Expected: Msg 547, the original error
END CATCH;
GO
-- Your own errors: THROW with a number (50000 or more), a message and a state.
-- Expected: Msg 50001, "An order needs at least one line."
THROW 50001, 'An order needs at least one line.', 1;
GO
-- Two THROW details: the statement before THROW must end with a semicolon,
-- and outside a TRY block THROW ends the batch. RAISERROR doesn't (at
-- severity 20 or higher it ends the whole connection instead).
