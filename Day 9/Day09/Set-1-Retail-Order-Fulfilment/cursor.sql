USE Day9RetailDB;
GO
CREATE OR ALTER PROCEDURE dbo.usp_CreateOverdueOrderFollowUps_Cursor
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @OrderID INT;

    DECLARE order_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT OrderID
        FROM dbo.Orders
        WHERE Status='Pending'
          AND OrderDate < DATEADD(DAY,-3,SYSDATETIME())
          AND NOT EXISTS
              (SELECT 1 FROM dbo.FollowUp f WHERE f.OrderID=Orders.OrderID);

    OPEN order_cursor;
    FETCH NEXT FROM order_cursor INTO @OrderID;
    WHILE @@FETCH_STATUS=0
    BEGIN
        INSERT dbo.FollowUp(OrderID,Message)
        VALUES (@OrderID,N'Please contact the customer regarding this pending order.');
        FETCH NEXT FROM order_cursor INTO @OrderID;
    END
    CLOSE order_cursor;
    DEALLOCATE order_cursor;
END;
GO

CREATE OR ALTER PROCEDURE dbo.usp_CreateOverdueOrderFollowUps_SetBased
AS
BEGIN
    SET NOCOUNT ON;
    INSERT dbo.FollowUp(OrderID,Message)
    SELECT o.OrderID,N'Please contact the customer regarding this pending order.'
    FROM dbo.Orders o
    WHERE o.Status='Pending'
      AND o.OrderDate < DATEADD(DAY,-3,SYSDATETIME())
      AND NOT EXISTS (SELECT 1 FROM dbo.FollowUp f WHERE f.OrderID=o.OrderID);
END;
GO

-- Run one approach at a time to avoid inserting the same follow-up twice.
-- EXEC dbo.usp_CreateOverdueOrderFollowUps_Cursor;
-- EXEC dbo.usp_CreateOverdueOrderFollowUps_SetBased;
-- SELECT * FROM dbo.FollowUp;
GO
