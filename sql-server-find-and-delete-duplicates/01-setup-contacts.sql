/* 01-setup-contacts.sql
   Shows:    seven contacts, four real people.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:17

   Run the scripts in order, in a test database.
   Everything is in the DupDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS DupDemo.Contacts;
DROP SCHEMA IF EXISTS DupDemo;
GO
CREATE SCHEMA DupDemo;
GO
CREATE TABLE DupDemo.Contacts
(
    ContactID int IDENTITY NOT NULL PRIMARY KEY,
    Email     varchar(50) NOT NULL,
    Phone     varchar(20) NULL,
    UpdatedOn date NOT NULL
);
INSERT INTO DupDemo.Contacts (Email, Phone, UpdatedOn) VALUES
    ('ann@example.com',  '555-0101', '2026-01-10'),
    ('ben@example.com',  NULL,       '2026-01-12'),
    ('ann@example.com',  '555-0199', '2026-05-02'),
    ('cara@example.com', '555-0103', '2026-02-20'),
    ('ben@example.com',  '555-0102', '2026-03-15'),
    ('ann@example.com',  NULL,       '2026-03-01'),
    ('dev@example.com',  '555-0104', '2026-04-04');
GO
