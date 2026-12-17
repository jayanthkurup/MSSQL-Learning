/* 05-isnull-vs-coalesce.sql
   Shows:    ISNULL cuts the text to its first argument's type; COALESCE doesn't.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:03

   Run the scripts in order, in a test database.
   Everything is in the NullDemo schema.
   Expected results are in the comments. */

SELECT Name,
       ISNULL(Country, 'unknown')   AS WithIsNull,
       COALESCE(Country, 'unknown') AS WithCoalesce,
       COALESCE(Phone, Mobile, 'no number') AS Contact
FROM NullDemo.Customers
ORDER BY CustomerID;
-- Expected: for Chen, WithIsNull is 'un' and WithCoalesce is 'unknown'.
-- ISNULL returns the type of its FIRST argument, char(2), and cuts the
-- text to fit. COALESCE returns a type that fits all of its arguments.
-- Contact: the first value that isn't NULL: Ann 020-1111, Bob 555-2222,
-- Chen no number, Dana no number, Eve 212-5555.
GO
