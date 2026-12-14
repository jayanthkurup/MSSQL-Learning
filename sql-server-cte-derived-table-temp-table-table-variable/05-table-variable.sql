/* 05-table-variable.sql
   Shows:    a table variable: the row estimate with and without deferred compilation.
   Requires: SQL Server 2016 SP1+ (2019+ for the query hint), or Azure SQL Database / Managed Instance
   Video:    3:53

   Run the scripts in order, in one query window, in a test database.
   Everything is in the HoldDemo schema.
   Expected results are in the comments. */

-- The two queries sit in a small procedure. CREATE OR ALTER throws the
-- old plan away, so every run starts from a new compile.
CREATE OR ALTER PROCEDURE HoldDemo.BigCustomerOrders
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Big TABLE (CustomerID int NOT NULL PRIMARY KEY);

    INSERT INTO @Big (CustomerID)
    SELECT CustomerID
    FROM HoldDemo.Orders
    GROUP BY CustomerID
    HAVING SUM(Amount) > 5000;          -- 180 customers

    SET STATISTICS IO ON;
    -- (a) SQL Server 2019+ at compatibility level 150 or higher: this
    --     statement is compiled after @Big is filled, so its row count is known.
    SELECT COUNT(*) AS Orders, SUM(o.Amount) AS Amount
    FROM @Big AS b
    JOIN HoldDemo.Orders AS o ON o.CustomerID = b.CustomerID;

    -- (b) The older behaviour, switched back on with a hint: this statement
    --     is compiled with the procedure, before @Big is filled. 1 row is assumed.
    SELECT COUNT(*) AS Orders, SUM(o.Amount) AS Amount
    FROM @Big AS b
    JOIN HoldDemo.Orders AS o ON o.CustomerID = b.CustomerID
    OPTION (USE HINT('DISABLE_DEFERRED_COMPILATION_TV'));
    SET STATISTICS IO OFF;
END;
GO
EXEC HoldDemo.BigCustomerOrders;
-- Expected: both queries return 18000 orders. Compare the estimated rows
-- for @Big in the two plans, and the logical reads on Orders in Messages:
-- 361 for (a), about 37,500 for (b).
GO
