USE RetailReturnsDB;
GO
  
SELECT r.ReturnID,c.CustomerName,r.ReturnDate,r.ReturnQty,r.Reason FROM Returns r INNER JOIN Customers c ON r.CustomerID=c.CustomerID;
GO

SELECT r.ReturnID,p.ProductName,p.Category,r.ReturnQty,r.Reason FROM Returns r INNER JOIN Products p ON r.ProductID=p.ProductID;
GO

SELECT p.ProductID,p.ProductName,s.TotalSoldQty,ISNULL(r.TotalReturnedQty,0) TotalReturnedQty,
CAST(ISNULL(r.TotalReturnedQty,0)*100.0/s.TotalSoldQty AS DECIMAL(6,2)) ReturnRatePercent
FROM Products p INNER JOIN (SELECT ProductID,SUM(Quantity) TotalSoldQty FROM Sales GROUP BY ProductID) s ON p.ProductID=s.ProductID
LEFT JOIN (SELECT ProductID,SUM(ReturnQty) TotalReturnedQty FROM Returns GROUP BY ProductID) r ON p.ProductID=r.ProductID
WHERE ISNULL(r.TotalReturnedQty,0)*100.0/s.TotalSoldQty>10;
GO

SELECT c.CustomerName,r.ReturnID,r.Reason FROM Customers c INNER JOIN Returns r ON c.CustomerID=r.CustomerID
LEFT JOIN Refunds f ON r.ReturnID=f.ReturnID WHERE f.RefundID IS NULL;
GO

SELECT s.StoreID,s.StoreName,SUM(f.RefundAmount) TotalRefund FROM Stores s
INNER JOIN Returns r ON s.StoreID=r.StoreID INNER JOIN Refunds f ON r.ReturnID=f.ReturnID
GROUP BY s.StoreID,s.StoreName HAVING SUM(f.RefundAmount)=(SELECT MAX(StoreTotal) FROM
(SELECT SUM(f2.RefundAmount) StoreTotal FROM Returns r2 INNER JOIN Refunds f2 ON r2.ReturnID=f2.ReturnID GROUP BY r2.StoreID) x);
GO

SELECT e.EmployeeName Employee,ISNULL(m.EmployeeName,'No Manager') Manager FROM Employees e LEFT JOIN Employees m ON e.ManagerID=m.EmployeeID;
GO

SELECT r.ReturnID,r.Reason,f.RefundAmount,ISNULL(f.RefundStatus,'No Refund Yet') RefundStatus
FROM Returns r LEFT JOIN Refunds f ON r.ReturnID=f.ReturnID;
GO
  
SELECT c.CustomerName,r.ReturnID,r.Reason FROM Customers c LEFT JOIN Returns r ON c.CustomerID=r.CustomerID ORDER BY c.CustomerID;
GO
  
SELECT p.ProductID,p.ProductName FROM Products p LEFT JOIN Returns r ON p.ProductID=r.ProductID WHERE r.ReturnID IS NULL;
GO

SELECT s.StoreID,s.StoreName,ISNULL(SUM(f.RefundAmount),0) TotalRefund FROM Stores s
LEFT JOIN Returns r ON s.StoreID=r.StoreID LEFT JOIN Refunds f ON r.ReturnID=f.ReturnID
GROUP BY s.StoreID,s.StoreName ORDER BY TotalRefund DESC;
GO

SELECT CustomerID,CustomerName FROM Customers WHERE CustomerID IN
(SELECT SubmittedByCustomerID FROM ReturnFeedback WHERE SubmittedByCustomerID IS NOT NULL);
GO

SELECT c.CustomerID,c.CustomerName FROM Customers c WHERE NOT EXISTS
(SELECT 1 FROM ReturnFeedback f WHERE f.SubmittedByCustomerID=c.CustomerID);
GO

SELECT CustomerID,CustomerName FROM Customers WHERE CustomerID NOT IN
(SELECT SubmittedByCustomerID FROM ReturnFeedback);
GO
  
SELECT s.StoreID,s.StoreName,SUM(f.RefundAmount) TotalRefund FROM Stores s
INNER JOIN Returns r ON s.StoreID=r.StoreID INNER JOIN Refunds f ON r.ReturnID=f.ReturnID
GROUP BY s.StoreID,s.StoreName,s.Region HAVING SUM(f.RefundAmount)>ANY
(SELECT SUM(f2.RefundAmount) FROM Stores s2 INNER JOIN Returns r2 ON s2.StoreID=r2.StoreID
INNER JOIN Refunds f2 ON r2.ReturnID=f2.ReturnID WHERE s2.Region=s.Region AND s2.StoreID<>s.StoreID GROUP BY s2.StoreID);
GO

SELECT p.ProductID,p.ProductName,SUM(f.RefundAmount) ProductRefund FROM Products p
INNER JOIN Returns r ON p.ProductID=r.ProductID INNER JOIN Refunds f ON r.ReturnID=f.ReturnID
GROUP BY p.ProductID,p.ProductName HAVING SUM(f.RefundAmount)>
(SELECT AVG(ProductTotal) FROM (SELECT SUM(f2.RefundAmount) ProductTotal FROM Returns r2
INNER JOIN Refunds f2 ON r2.ReturnID=f2.ReturnID GROUP BY r2.ProductID) x);
GO

SELECT r.ReturnID,r.Reason,f.Rating,f.Comments FROM Returns r LEFT JOIN ReturnFeedback f ON r.ReturnID=f.ReturnID;
GO
