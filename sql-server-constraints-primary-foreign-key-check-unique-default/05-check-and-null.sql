/* 05-check-and-null.sql
   Shows:    CHECK: a rule every row passes, and why NULL slips through.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:33

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

-- Expected: fails with Msg 547, "The INSERT statement conflicted with
-- the CHECK constraint "CK_OrderLines_Qty"."
INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty)
VALUES (1003, 1, 0);
GO

-- Gotcha: a CHECK only rejects FALSE. NULL makes it UNKNOWN, which passes.
ALTER TABLE Bakery.Products ADD Discount decimal(3,2) NULL
    CONSTRAINT CK_Products_Discount CHECK (Discount BETWEEN 0 AND 0.5);
GO
INSERT INTO Bakery.Products (ProductID, Name, UnitPrice, Discount)
VALUES (5, 'Brioche', 3.50, NULL);   -- succeeds: NULL isn't checked
-- Expected 1 row: Brioche, Discount NULL. Add NOT NULL if a value is required.
SELECT Name, Discount FROM Bakery.Products WHERE ProductID = 5;
GO
