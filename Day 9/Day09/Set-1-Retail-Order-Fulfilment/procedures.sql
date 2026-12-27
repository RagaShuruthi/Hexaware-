USE Day9RetailDB;
GO
CREATE OR ALTER PROCEDURE dbo.usp_PlaceOrder
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT,
    @NewOrderNumber INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET @NewOrderNumber = NULL;

    BEGIN TRY
        IF @Quantity <= 0 THROW 50001, 'Quantity must be greater than zero.', 1;
        IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE CustomerID=@CustomerID)
            THROW 50002, 'Customer does not exist.', 1;

        BEGIN TRANSACTION;

        DECLARE @AvailableStock INT, @UnitPrice DECIMAL(12,2);
        SELECT @AvailableStock=StockQty, @UnitPrice=SellingPrice
        FROM dbo.Products WITH (UPDLOCK,HOLDLOCK)
        WHERE ProductID=@ProductID;

        IF @AvailableStock IS NULL
            THROW 50003, 'Product does not exist.', 1;
        IF @AvailableStock < @Quantity
            THROW 50004, 'Insufficient stock.', 1;

        INSERT dbo.Orders(CustomerID,OrderDate,Status)
        VALUES (@CustomerID,SYSDATETIME(),'Pending');

        SET @NewOrderNumber = CONVERT(INT,SCOPE_IDENTITY());

        INSERT dbo.OrderLines(OrderID,ProductID,Quantity,UnitPrice)
        VALUES (@NewOrderNumber,@ProductID,@Quantity,@UnitPrice);

        UPDATE dbo.Products
        SET StockQty=StockQty-@Quantity
        WHERE ProductID=@ProductID;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
        SET @NewOrderNumber = NULL;
        THROW;
    END CATCH
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_OrderTotalWithTax
(
    @OrderID INT,
    @TaxRate DECIMAL(5,4)
)
RETURNS DECIMAL(14,2)
AS
BEGIN
    DECLARE @Total DECIMAL(14,2);
    SELECT @Total = SUM(Quantity * UnitPrice) * (1 + @TaxRate)
    FROM dbo.OrderLines
    WHERE OrderID=@OrderID;
    RETURN COALESCE(@Total,0);
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_CustomerOrders
(
    @CustomerID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT o.OrderID,o.OrderDate,o.Status,
           SUM(ol.Quantity*ol.UnitPrice) AS Subtotal
    FROM dbo.Orders o
    LEFT JOIN dbo.OrderLines ol ON ol.OrderID=o.OrderID
    WHERE o.CustomerID=@CustomerID
    GROUP BY o.OrderID,o.OrderDate,o.Status
);
GO

-- Demo procedure and function calls:
-- DECLARE @OrderNo INT;
-- EXEC dbo.usp_PlaceOrder @CustomerID=1,@ProductID=3,@Quantity=1,@NewOrderNumber=@OrderNo OUTPUT;
-- SELECT @OrderNo AS NewOrderNumber;
-- SELECT dbo.fn_OrderTotalWithTax(1001,0.18) AS TotalWithTax;
-- SELECT * FROM dbo.fn_CustomerOrders(1);
GO
