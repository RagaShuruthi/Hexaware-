USE MarketNestStore;
GO

/* Add a small sales history to support the reports. */
INSERT INTO dbo.CustomerOrder(CustomerName, OrderDate, OrderStatus)
VALUES
('Ravi Kumar', '2026-10-04', 'COMPLETED'),
('Maya Sen',   '2026-10-18', 'COMPLETED'),
('Ira Paul',   '2026-11-03', 'COMPLETED'),
('Dev Rao',    '2026-11-21', 'COMPLETED'),
('Nila Das',   '2026-12-02', 'COMPLETED');

DECLARE @SalesOrder TABLE
(
    OrderID INT,
    ProductID INT,
    Quantity INT
);

INSERT INTO @SalesOrder
SELECT MAX(CASE WHEN CustomerName = 'Ravi Kumar' THEN OrderID END), 801, 3
FROM dbo.CustomerOrder WHERE CustomerName = 'Ravi Kumar'
UNION ALL
SELECT MAX(CASE WHEN CustomerName = 'Maya Sen' THEN OrderID END), 803, 2
FROM dbo.CustomerOrder WHERE CustomerName = 'Maya Sen'
UNION ALL
SELECT MAX(CASE WHEN CustomerName = 'Ira Paul' THEN OrderID END), 801, 4
FROM dbo.CustomerOrder WHERE CustomerName = 'Ira Paul'
UNION ALL
SELECT MAX(CASE WHEN CustomerName = 'Dev Rao' THEN OrderID END), 805, 2
FROM dbo.CustomerOrder WHERE CustomerName = 'Dev Rao'
UNION ALL
SELECT MAX(CASE WHEN CustomerName = 'Nila Das' THEN OrderID END), 803, 3
FROM dbo.CustomerOrder WHERE CustomerName = 'Nila Das';

INSERT INTO dbo.OrderLine(OrderID, ProductID, Quantity, UnitPrice)
SELECT s.OrderID, s.ProductID, s.Quantity, p.UnitPrice
FROM @SalesOrder AS s
JOIN dbo.StoreProduct AS p ON p.ProductID = s.ProductID
WHERE s.OrderID IS NOT NULL;
GO

/* 1. Correlated subquery: products whose stock is below their category average. */
SELECT p.ProductID, p.ProductName, c.CategoryName, p.UnitsInStock
FROM dbo.StoreProduct AS p
INNER JOIN dbo.ProductCategory AS c ON c.CategoryID = p.CategoryID
WHERE p.UnitsInStock <
(
    SELECT AVG(CAST(p2.UnitsInStock AS DECIMAL(10,2)))
    FROM dbo.StoreProduct AS p2
    WHERE p2.CategoryID = p.CategoryID
)
ORDER BY c.CategoryName, p.UnitsInStock;
GO

/* 2. Rank products by sales inside each category and return top three. */
;WITH ProductSales AS
(
    SELECT p.ProductID, p.ProductName, p.CategoryID,
           SUM(ol.Quantity) AS UnitsSold,
           SUM(ol.Quantity * ol.UnitPrice) AS SalesValue
    FROM dbo.StoreProduct AS p
    INNER JOIN dbo.OrderLine AS ol ON ol.ProductID = p.ProductID
    INNER JOIN dbo.CustomerOrder AS o ON o.OrderID = ol.OrderID
    WHERE o.OrderStatus = 'COMPLETED'
    GROUP BY p.ProductID, p.ProductName, p.CategoryID
),
RankedProducts AS
(
    SELECT *,
           ROW_NUMBER() OVER
             (PARTITION BY CategoryID ORDER BY UnitsSold DESC, ProductID) AS CategoryPosition
    FROM ProductSales
)
SELECT c.CategoryName, rp.ProductID, rp.ProductName,
       rp.UnitsSold, rp.SalesValue, rp.CategoryPosition
FROM RankedProducts AS rp
INNER JOIN dbo.ProductCategory AS c ON c.CategoryID = rp.CategoryID
WHERE rp.CategoryPosition <= 3
ORDER BY c.CategoryName, rp.CategoryPosition;
GO

/* 3. Monthly product sales with previous and next month values. */
;WITH MonthlyProductSales AS
(
    SELECT ol.ProductID,
           DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1) AS SalesMonth,
           SUM(ol.Quantity * ol.UnitPrice) AS MonthlyRevenue
    FROM dbo.OrderLine AS ol
    INNER JOIN dbo.CustomerOrder AS o ON o.OrderID = ol.OrderID
    WHERE o.OrderStatus = 'COMPLETED'
    GROUP BY ol.ProductID,
             DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1)
),
MonthComparisons AS
(
    SELECT ProductID, SalesMonth, MonthlyRevenue,
           LAG(MonthlyRevenue) OVER
             (PARTITION BY ProductID ORDER BY SalesMonth) AS PreviousMonthRevenue,
           LEAD(MonthlyRevenue) OVER
             (PARTITION BY ProductID ORDER BY SalesMonth) AS NextMonthRevenue
    FROM MonthlyProductSales
)
SELECT p.ProductName, SalesMonth, MonthlyRevenue,
       PreviousMonthRevenue,
       MonthlyRevenue - PreviousMonthRevenue AS ChangeFromPreviousMonth,
       NextMonthRevenue
FROM MonthComparisons AS mc
INNER JOIN dbo.StoreProduct AS p ON p.ProductID = mc.ProductID
ORDER BY p.ProductName, SalesMonth;
GO
