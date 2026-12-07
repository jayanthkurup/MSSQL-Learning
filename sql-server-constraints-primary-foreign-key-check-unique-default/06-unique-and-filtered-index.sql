/* 06-unique-and-filtered-index.sql
   Shows:    UNIQUE: duplicates fail; only one NULL, so a filtered unique index for optional columns.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    5:33

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

-- Expected: fails with Msg 2627, "Violation of UNIQUE KEY constraint
-- 'UQ_Customers_Email'."
INSERT INTO Bakery.Customers (CustomerID, Name, Email, City)
VALUES (3, 'A. Rao', 'asha@example.com', 'Mumbai');
GO

-- Gotcha: a UNIQUE constraint allows only ONE NULL in SQL Server.
-- For "unique when present", use a filtered unique index (2008+):
ALTER TABLE Bakery.Customers ADD Phone varchar(20) NULL;
GO
CREATE UNIQUE INDEX UX_Customers_Phone
    ON Bakery.Customers (Phone)
    WHERE Phone IS NOT NULL;
GO
