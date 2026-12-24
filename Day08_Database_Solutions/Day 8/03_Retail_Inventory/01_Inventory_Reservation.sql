/*
  Project: MarketNest Stock Guard
  Scenario: Reduce stock and create an order as one atomic operation.
  Concepts: transaction, TRY...CATCH, THROW, correlated subquery.
*/
USE master;
GO
IF DB_ID(N'MarketNestStore') IS NOT NULL
BEGIN
    ALTER DATABASE MarketNestStore SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE MarketNestStore;
END;
GO
CREATE DATABASE MarketNestStore;
GO
USE MarketNestStore;
GO

CREATE TABLE dbo.ProductCategory
(
    CategoryID INT PRIMARY KEY,
    CategoryName NVARCHAR(40) NOT NULL
);

CREATE TABLE dbo.StoreProduct
(
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(80) NOT NULL,
    CategoryID INT NOT NULL REFERENCES dbo.ProductCategory(CategoryID),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice > 0),
    UnitsInStock INT NOT NULL CHECK (UnitsInStock >= 0)
);

CREATE TABLE dbo.CustomerOrder
(
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName NVARCHAR(60) NOT NULL,
    OrderDate DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),
    OrderStatus VARCHAR(15) NOT NULL
);

CREATE TABLE dbo.OrderLine
(
    OrderLineID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL REFERENCES dbo.CustomerOrder(OrderID),
    ProductID INT NOT NULL REFERENCES dbo.StoreProduct(ProductID),
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL
);
GO

INSERT INTO dbo.ProductCategory VALUES
(1, 'Accessories'), (2, 'Home Audio'), (3, 'Wearables');

INSERT INTO dbo.StoreProduct VALUES
(801, 'Wireless Mouse', 1, 850.00, 24),
(802, 'Mechanical Keyboard', 1, 2400.00, 8),
(803, 'Bluetooth Speaker', 2, 3200.00, 14),
(804, 'Studio Headphones', 2, 5200.00, 5),
(805, 'Fitness Band', 3, 1800.00, 30),
(806, 'Smart Watch', 3, 6500.00, 9);
GO

/* Order lines to be reserved. Edit quantities to test different cases. */
DECLARE @RequestedItems TABLE
(
    ProductID INT PRIMARY KEY,
    Quantity INT NOT NULL
);
INSERT INTO @RequestedItems(ProductID, Quantity)
VALUES (801, 2), (803, 1);

DECLARE @NewOrderID INT;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Check all requested products before inserting the order.
    IF EXISTS
    (
        SELECT 1
        FROM @RequestedItems AS r
        LEFT JOIN dbo.StoreProduct AS p WITH (UPDLOCK, HOLDLOCK)
          ON p.ProductID = r.ProductID
        WHERE p.ProductID IS NULL OR p.UnitsInStock < r.Quantity
    )
        THROW 53001, 'One or more products are unavailable in the requested quantity.', 1;

    INSERT INTO dbo.CustomerOrder(CustomerName, OrderStatus)
    VALUES ('Kavya Nair', 'CONFIRMED');

    SET @NewOrderID = SCOPE_IDENTITY();

    UPDATE p
       SET p.UnitsInStock = p.UnitsInStock - r.Quantity
    FROM dbo.StoreProduct AS p
    INNER JOIN @RequestedItems AS r ON r.ProductID = p.ProductID;

    INSERT INTO dbo.OrderLine(OrderID, ProductID, Quantity, UnitPrice)
    SELECT @NewOrderID, p.ProductID, r.Quantity, p.UnitPrice
    FROM @RequestedItems AS r
    INNER JOIN dbo.StoreProduct AS p ON p.ProductID = r.ProductID;

    COMMIT TRANSACTION;
    PRINT CONCAT('Order created. Order ID: ', @NewOrderID);
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    PRINT CONCAT('Order cancelled: ', ERROR_MESSAGE());
END CATCH;
GO

SELECT * FROM dbo.StoreProduct ORDER BY ProductID;
SELECT * FROM dbo.CustomerOrder ORDER BY OrderID;
SELECT * FROM dbo.OrderLine ORDER BY OrderLineID;
GO

/* Deliberate insufficient-stock test: request more units than available.
   No order or order lines should be committed, and stock must remain unchanged. */
DECLARE @BeforeStock INT =
    (SELECT UnitsInStock FROM dbo.StoreProduct WHERE ProductID = 804);
DECLARE @FailedOrderID INT;

BEGIN TRY
    BEGIN TRANSACTION;

    IF (SELECT UnitsInStock FROM dbo.StoreProduct WITH (UPDLOCK, HOLDLOCK)
        WHERE ProductID = 804) < 99
        THROW 53002, 'Insufficient stock for product 804.', 1;

    INSERT INTO dbo.CustomerOrder(CustomerName, OrderStatus)
    VALUES ('Test Customer', 'CONFIRMED');
    SET @FailedOrderID = SCOPE_IDENTITY();

    UPDATE dbo.StoreProduct SET UnitsInStock = UnitsInStock - 99
    WHERE ProductID = 804;

    INSERT INTO dbo.OrderLine(OrderID, ProductID, Quantity, UnitPrice)
    SELECT @FailedOrderID, ProductID, 99, UnitPrice
    FROM dbo.StoreProduct WHERE ProductID = 804;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    PRINT CONCAT('Expected stock rollback: ', ERROR_MESSAGE());
END CATCH;

SELECT ProductID, UnitsInStock,
       CASE WHEN UnitsInStock = @BeforeStock THEN 'STOCK UNCHANGED'
            ELSE 'CHECK REQUIRED' END AS RollbackEvidence
FROM dbo.StoreProduct WHERE ProductID = 804;

SELECT COUNT(*) AS FailedTestOrders
FROM dbo.CustomerOrder WHERE CustomerName = 'Test Customer';
GO
