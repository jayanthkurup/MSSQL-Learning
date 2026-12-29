/* 07-column-properties.sql
   Shows:    formula, deterministic, indexable; needs scripts 03, 05 and 06.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:48

   Run the scripts in order, in a test database.
   Everything is in the ComputedDemo schema.
   Expected results are in the comments. */

SELECT name, definition, is_persisted,
       COLUMNPROPERTY(object_id, name, 'IsDeterministic') AS IsDeterministic,
       COLUMNPROPERTY(object_id, name, 'IsIndexable') AS IsIndexable
FROM sys.computed_columns
WHERE object_id = OBJECT_ID('ComputedDemo.Orders');
-- Expected: Domain and Total are deterministic and indexable (1 and 1), AgeInDays is not (0 and 0).
GO
