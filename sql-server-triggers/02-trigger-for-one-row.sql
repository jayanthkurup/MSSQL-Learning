/* 02-trigger-for-one-row.sql
   Shows:    the trap: three changes, one log row.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    2:13

   Run the scripts in order, in a test database.
   Everything is in the TriggerDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER TRIGGER TriggerDemo.trg_Products_Price
ON TriggerDemo.Products AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @id int, @old decimal(9,2), @new decimal(9,2);
    SELECT @id = ProductID, @new = Price FROM inserted;
    SELECT @old = Price FROM deleted WHERE ProductID = @id;
    INSERT INTO TriggerDemo.PriceLog VALUES (@id, @old, @new);
END;
GO
UPDATE TriggerDemo.Products SET Price = Price + 5;

SELECT * FROM TriggerDemo.PriceLog ORDER BY ProductID;
-- Expected: one row, although three prices changed.
GO
