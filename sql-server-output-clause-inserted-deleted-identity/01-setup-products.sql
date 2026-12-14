/* 01-setup-products.sql
   Shows:    the Stock schema: three products and an empty price audit table.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:24

   Run the scripts in order, in a test database: each Expected comment
   assumes the scripts before it ran once. 01 rebuilds the Stock schema.
   Expected results are in the comments. */

IF SCHEMA_ID('Stock') IS NULL EXEC('CREATE SCHEMA Stock');
GO
IF OBJECT_ID('Stock.PriceAudit') IS NOT NULL DROP TABLE Stock.PriceAudit;
IF OBJECT_ID('Stock.Products')   IS NOT NULL DROP TABLE Stock.Products;
GO
CREATE TABLE Stock.Products
(
    ProductID int IDENTITY(1, 1) NOT NULL PRIMARY KEY,
    Sku       varchar(20)   NOT NULL UNIQUE,
    Name      varchar(50)   NOT NULL,
    Price     decimal(10,2) NOT NULL
);

-- An audit table filled by OUTPUT INTO: no triggers, no foreign keys,
-- no CHECK constraints (OUTPUT INTO doesn't allow them on its target).
CREATE TABLE Stock.PriceAudit
(
    AuditID   int IDENTITY(1, 1) NOT NULL PRIMARY KEY,
    ProductID int           NOT NULL,
    OldPrice  decimal(10,2) NOT NULL,
    NewPrice  decimal(10,2) NOT NULL,
    ChangedAt datetime2(0)  NOT NULL DEFAULT SYSDATETIME()
);

INSERT INTO Stock.Products (Sku, Name, Price)
VALUES ('SKU-001', 'Kettle', 30.00), ('SKU-002', 'Toaster', 25.00), ('SKU-003', 'Mug', 8.00);
GO
