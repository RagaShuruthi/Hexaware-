-- Day 5: Retail Inventory and Product Reviews
-- Run this script in SSMS. It creates the database and its relational schema.

IF DB_ID(N'RetailInventoryDB') IS NULL
    CREATE DATABASE RetailInventoryDB;
GO

USE RetailInventoryDB;
GO

-- Drop child tables first so the script can be rerun.
DROP TABLE IF EXISTS dbo.Inventory;
DROP TABLE IF EXISTS dbo.Products;
DROP TABLE IF EXISTS dbo.Warehouses;
DROP TABLE IF EXISTS dbo.Suppliers;
DROP TABLE IF EXISTS dbo.Categories;
GO

CREATE TABLE dbo.Categories (
    CategoryID INT NOT NULL,
    CategoryName NVARCHAR(80) NOT NULL,
    CONSTRAINT PK_Categories PRIMARY KEY (CategoryID),
    CONSTRAINT UQ_Categories_CategoryName UNIQUE (CategoryName)
);
GO

CREATE TABLE dbo.Suppliers (
    SupplierID INT NOT NULL,
    SupplierName NVARCHAR(120) NOT NULL,
    SupplierPhone VARCHAR(15) NOT NULL,
    CONSTRAINT PK_Suppliers PRIMARY KEY (SupplierID),
    CONSTRAINT UQ_Suppliers_SupplierPhone UNIQUE (SupplierPhone)
);
GO

CREATE TABLE dbo.Warehouses (
    WarehouseID INT NOT NULL,
    WarehouseName NVARCHAR(100) NOT NULL,
    City NVARCHAR(80) NOT NULL,
    CONSTRAINT PK_Warehouses PRIMARY KEY (WarehouseID),
    CONSTRAINT UQ_Warehouses_NameCity UNIQUE (WarehouseName, City)
);
GO

CREATE TABLE dbo.Products (
    ProductID INT NOT NULL,
    SKU VARCHAR(20) NOT NULL,
    ProductName NVARCHAR(120) NOT NULL,
    CategoryID INT NOT NULL,
    SupplierID INT NOT NULL,
    IsDiscontinued BIT NOT NULL CONSTRAINT DF_Products_IsDiscontinued DEFAULT (0),
    CONSTRAINT PK_Products PRIMARY KEY (ProductID),
    CONSTRAINT UQ_Products_SKU UNIQUE (SKU),
    CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryID)
        REFERENCES dbo.Categories(CategoryID)
        ON UPDATE CASCADE,
    CONSTRAINT FK_Products_Suppliers FOREIGN KEY (SupplierID)
        REFERENCES dbo.Suppliers(SupplierID)
        ON UPDATE CASCADE
);
GO

CREATE TABLE dbo.Inventory (
    ProductID INT NOT NULL,
    WarehouseID INT NOT NULL,
    Quantity INT NOT NULL CONSTRAINT DF_Inventory_Quantity DEFAULT (0),
    ReorderLevel INT NOT NULL CONSTRAINT DF_Inventory_ReorderLevel DEFAULT (5),
    LastStockCheck DATE NOT NULL CONSTRAINT DF_Inventory_LastStockCheck DEFAULT (CONVERT(date, GETDATE())),
    CONSTRAINT PK_Inventory PRIMARY KEY (ProductID, WarehouseID),
    CONSTRAINT CK_Inventory_Quantity CHECK (Quantity >= 0),
    CONSTRAINT CK_Inventory_ReorderLevel CHECK (ReorderLevel >= 0),
    CONSTRAINT FK_Inventory_Products FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID)
        ON DELETE CASCADE,
    CONSTRAINT FK_Inventory_Warehouses FOREIGN KEY (WarehouseID)
        REFERENCES dbo.Warehouses(WarehouseID)
        ON DELETE CASCADE
);
GO

-- Verify table creation.
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO
