-- Run AFTER schema.sql and seed_data.sql in RetailInventoryDB.
-- Each statement is intentionally invalid and should fail.
-- Run ONE statement at a time so you can capture each error clearly.

USE RetailInventoryDB;
GO

-- TEST 1: Duplicate primary key (CategoryID 1 already exists).
INSERT INTO dbo.Categories (CategoryID, CategoryName)
VALUES (1, N'Duplicate Category');
GO

-- TEST 2: Missing parent row (CategoryID 999 does not exist).
INSERT INTO dbo.Products
(ProductID, SKU, ProductName, CategoryID, SupplierID)
VALUES (999, 'SKU-999', N'Invalid Parent Product', 999, 1);
GO

-- TEST 3: Negative quantity violates CHECK (Quantity >= 0).
INSERT INTO dbo.Inventory
(ProductID, WarehouseID, Quantity, ReorderLevel)
VALUES (101, 10, -5, 2);
GO

-- TEST 4: NULL in mandatory column ProductName.
INSERT INTO dbo.Products
(ProductID, SKU, ProductName, CategoryID, SupplierID)
VALUES (998, 'SKU-998', NULL, 1, 1);
GO
