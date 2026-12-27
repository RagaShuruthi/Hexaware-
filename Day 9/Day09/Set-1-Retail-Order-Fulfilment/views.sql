USE Day9RetailDB;
GO
CREATE OR ALTER VIEW dbo.vw_order_summary
AS
SELECT o.OrderID, o.OrderDate, o.Status,
       c.CustomerID, c.CustomerName,
       COUNT(ol.OrderLineID) AS LineCount,
       SUM(ol.Quantity) AS TotalUnits,
       SUM(ol.Quantity * ol.UnitPrice) AS OrderAmount
FROM dbo.Orders AS o
JOIN dbo.Customers AS c ON c.CustomerID = o.CustomerID
LEFT JOIN dbo.OrderLines AS ol ON ol.OrderID = o.OrderID
GROUP BY o.OrderID,o.OrderDate,o.Status,c.CustomerID,c.CustomerName;
GO

CREATE OR ALTER VIEW dbo.vw_low_stock
AS
SELECT ProductID,ProductName,StockQty,ReorderLevel
FROM dbo.Products
WHERE StockQty <= ReorderLevel;
GO

/* Simple single-table view: WITH CHECK OPTION prevents inserts/updates
   through the view from moving a row outside Status='Pending'. */
CREATE OR ALTER VIEW dbo.vw_pending_orders
AS
SELECT OrderID,CustomerID,OrderDate,Status
FROM dbo.Orders
WHERE Status='Pending'
WITH CHECK OPTION;
GO

-- Demonstration: this succeeds only while the row remains Pending.
-- UPDATE dbo.vw_pending_orders SET OrderDate=SYSDATETIME() WHERE OrderID=1001;
-- This statement is rejected by WITH CHECK OPTION:
-- UPDATE dbo.vw_pending_orders SET Status='Shipped' WHERE OrderID=1001;

SELECT * FROM dbo.vw_order_summary;
SELECT * FROM dbo.vw_low_stock;
GO
