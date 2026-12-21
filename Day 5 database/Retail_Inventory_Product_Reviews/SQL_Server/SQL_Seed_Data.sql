USE RetailInventoryDB;
GO

INSERT INTO dbo.Categories (CategoryID, CategoryName) VALUES
(1, N'Electronics'), (2, N'Accessories'), (3, N'Home Appliances'),
(4, N'Furniture'), (5, N'Kitchen'), (6, N'Stationery'),
(7, N'Sports'), (8, N'Toys'), (9, N'Personal Care'), (10, N'Books');
GO

INSERT INTO dbo.Suppliers (SupplierID, SupplierName, SupplierPhone) VALUES
(1, N'ABC Traders', '9876543210'),
(2, N'XYZ Suppliers', '9876501234'),
(3, N'South Distributors', '9840012345'),
(4, N'Prime Wholesale', '9840023456'),
(5, N'Greenline Supply', '9840034567'),
(6, N'City Merchants', '9840045678'),
(7, N'Bright Star Imports', '9840056789'),
(8, N'Universal Stores', '9840067890'),
(9, N'Velvet Supply Co', '9840078901'),
(10, N'NextGen Distributors', '9840089012');
GO

INSERT INTO dbo.Warehouses (WarehouseID, WarehouseName, City) VALUES
(1, N'Central Warehouse', N'Salem'),
(2, N'North Warehouse', N'Chennai'),
(3, N'South Warehouse', N'Coimbatore'),
(4, N'East Warehouse', N'Erode'),
(5, N'West Warehouse', N'Tiruppur'),
(6, N'City Warehouse', N'Madurai'),
(7, N'Airport Warehouse', N'Trichy'),
(8, N'Harbour Warehouse', N'Tuticorin'),
(9, N'Industrial Warehouse', N'Hosur'),
(10, N'Outlet Warehouse', N'Bengaluru');
GO

INSERT INTO dbo.Products
(ProductID, SKU, ProductName, CategoryID, SupplierID, IsDiscontinued) VALUES
(101, 'SKU-101', N'Laptop', 1, 1, 0),
(102, 'SKU-102', N'Wireless Mouse', 2, 1, 0),
(103, 'SKU-103', N'Keyboard', 2, 2, 0),
(104, 'SKU-104', N'Mixer Grinder', 3, 3, 0),
(105, 'SKU-105', N'Office Chair', 4, 4, 0),
(106, 'SKU-106', N'Cookware Set', 5, 5, 0),
(107, 'SKU-107', N'Notebook Pack', 6, 6, 0),
(108, 'SKU-108', N'Football', 7, 7, 0),
(109, 'SKU-109', N'Building Blocks', 8, 8, 1),
(110, 'SKU-110', N'Skin Care Kit', 9, 9, 0);
GO

INSERT INTO dbo.Inventory
(ProductID, WarehouseID, Quantity, ReorderLevel) VALUES
(101, 1, 20, 5), (102, 1, 50, 10), (103, 2, 35, 8),
(104, 3, 18, 5), (105, 4, 12, 3), (106, 5, 25, 6),
(107, 6, 100, 20), (108, 7, 15, 5), (109, 8, 0, 4),
(110, 9, 40, 10);
GO

-- Confirm at least 10 rows in every table.
SELECT 'Categories' AS TableName, COUNT(*) AS RowCount FROM dbo.Categories
UNION ALL SELECT 'Suppliers', COUNT(*) FROM dbo.Suppliers
UNION ALL SELECT 'Warehouses', COUNT(*) FROM dbo.Warehouses
UNION ALL SELECT 'Products', COUNT(*) FROM dbo.Products
UNION ALL SELECT 'Inventory', COUNT(*) FROM dbo.Inventory;
GO

-- Required UPDATE demonstration: before, update, after.
SELECT SupplierID, SupplierName, SupplierPhone
FROM dbo.Suppliers WHERE SupplierID = 1;
GO
UPDATE dbo.Suppliers
SET SupplierPhone = '9000011111'
WHERE SupplierID = 1;
GO
SELECT SupplierID, SupplierName, SupplierPhone
FROM dbo.Suppliers WHERE SupplierID = 1;
GO

-- Required DELETE demonstration: before, delete, after.
SELECT ProductID, SKU, ProductName, IsDiscontinued
FROM dbo.Products WHERE SKU = 'SKU-109';
GO
DELETE FROM dbo.Products
WHERE SKU = 'SKU-109' AND IsDiscontinued = 1;
GO
SELECT ProductID, SKU, ProductName, IsDiscontinued
FROM dbo.Products WHERE SKU = 'SKU-109';
GO

-- Final inventory view.
SELECT p.SKU, p.ProductName, c.CategoryName, s.SupplierName,
       w.WarehouseName, i.Quantity, i.ReorderLevel
FROM dbo.Inventory AS i
JOIN dbo.Products AS p ON p.ProductID = i.ProductID
JOIN dbo.Categories AS c ON c.CategoryID = p.CategoryID
JOIN dbo.Suppliers AS s ON s.SupplierID = p.SupplierID
JOIN dbo.Warehouses AS w ON w.WarehouseID = i.WarehouseID
ORDER BY p.ProductID;
GO
