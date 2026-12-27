/* Run in SQL Server Management Studio. Creates a self-contained sample schema. */
IF DB_ID(N'Day9RetailDB') IS NULL CREATE DATABASE Day9RetailDB;
GO
USE Day9RetailDB;
GO

DROP TABLE IF EXISTS dbo.FollowUp;
DROP TABLE IF EXISTS dbo.OrderLines;
DROP TABLE IF EXISTS dbo.Orders;
DROP TABLE IF EXISTS dbo.Products;
DROP TABLE IF EXISTS dbo.Suppliers;
DROP TABLE IF EXISTS dbo.Customers;
GO

CREATE TABLE dbo.Customers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) NULL
);

CREATE TABLE dbo.Suppliers
(
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName NVARCHAR(100) NOT NULL
);

CREATE TABLE dbo.Products
(
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    SellingPrice DECIMAL(12,2) NOT NULL CHECK (SellingPrice >= 0),
    CostPrice DECIMAL(12,2) NOT NULL CHECK (CostPrice >= 0),
    SupplierID INT NULL REFERENCES dbo.Suppliers(SupplierID),
    StockQty INT NOT NULL CHECK (StockQty >= 0),
    ReorderLevel INT NOT NULL DEFAULT 5 CHECK (ReorderLevel >= 0)
);

CREATE TABLE dbo.Orders
(
    OrderID INT IDENTITY(1001,1) PRIMARY KEY,
    CustomerID INT NOT NULL REFERENCES dbo.Customers(CustomerID),
    OrderDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Status VARCHAR(20) NOT NULL DEFAULT 'Pending'
        CHECK (Status IN ('Pending','Processing','Shipped','Delivered','Cancelled'))
);

CREATE TABLE dbo.OrderLines
(
    OrderLineID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL REFERENCES dbo.Orders(OrderID),
    ProductID INT NOT NULL REFERENCES dbo.Products(ProductID),
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(12,2) NOT NULL CHECK (UnitPrice >= 0)
);

CREATE TABLE dbo.FollowUp
(
    FollowUpID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL REFERENCES dbo.Orders(OrderID),
    FollowUpDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Message NVARCHAR(250) NOT NULL
);

INSERT dbo.Customers(CustomerName,Email)
VALUES ('Ananya','ananya@example.com'),('Karthik','karthik@example.com');

INSERT dbo.Suppliers(SupplierName)
VALUES ('ABC Distributors'),('South Supplies');

INSERT dbo.Products(ProductName,SellingPrice,CostPrice,SupplierID,StockQty,ReorderLevel)
VALUES ('Keyboard',900,600,1,20,5),
       ('Mouse',450,250,2,4,5),
       ('Monitor',8500,7000,1,10,3);

INSERT dbo.Orders(CustomerID,OrderDate,Status)
VALUES (1,DATEADD(DAY,-5,SYSDATETIME()),'Pending'),
       (2,DATEADD(DAY,-1,SYSDATETIME()),'Pending');

INSERT dbo.OrderLines(OrderID,ProductID,Quantity,UnitPrice)
VALUES (1001,1,2,900),(1002,2,1,450);
GO
