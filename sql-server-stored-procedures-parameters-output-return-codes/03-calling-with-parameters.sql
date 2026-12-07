/* 03-calling-with-parameters.sql
   Shows:    EXEC with named parameters, a default, and by position.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:31

   Run the scripts in order, in a test database. One call in 06 fails
   ON PURPOSE; the comment above it says which error to expect.
   Expected results are in the comments. */

-- Expected 3 rows: products 1, 2, 3 (@MinQty takes its default, 1).
EXEC Bakery.GetOrderLines @OrderID = 1001;
-- Expected 2 rows: products 1 (Qty 3) and 3 (Qty 2).
EXEC Bakery.GetOrderLines @OrderID = 1001, @MinQty = 2;
-- The same call by position. It works, but named parameters survive
-- someone adding or reordering parameters later.
EXEC Bakery.GetOrderLines 1001, 2;
GO

-- SET NOCOUNT ON stops the "(1 row affected)" message after every
-- statement inside the procedure. Those messages are extra network
-- traffic, and some client libraries mistake them for results.
