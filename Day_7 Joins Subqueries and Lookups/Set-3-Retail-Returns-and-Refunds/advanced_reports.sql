USE RetailReturnsDB;
GO
-- Q1: Returns with customer names
SELECT r.ReturnID,c.CustomerName,r.ReturnDate,r.ReturnQty,r.Reason FROM Returns r INNER JOIN Customers c ON r.CustomerID=c.CustomerID;
GO
-- Q2: Returns with product details
SELECT r.ReturnID,p.ProductName,p.Category,r.ReturnQty,r.Reason FROM Returns r INNER JOIN Products p ON r.ProductID=p.ProductID;
GO
-- Q3: Product return rate above 10 percent; aggregate separately to avoid row multiplication
SELECT p.ProductID,p.ProductName,s.TotalSoldQty,ISNULL(r.TotalReturnedQty,0) TotalReturnedQty,
CAST(ISNULL(r.TotalReturnedQty,0)*100.0/s.TotalSoldQty AS DECIMAL(6,2)) ReturnRatePercent
FROM Products p INNER JOIN (SELECT ProductID,SUM(Quantity) TotalSoldQty FROM Sales GROUP BY ProductID) s ON p.ProductID=s.ProductID
LEFT JOIN (SELECT ProductID,SUM(ReturnQty) TotalReturnedQty FROM Returns GROUP BY ProductID) r ON p.ProductID=r.ProductID
WHERE ISNULL(r.TotalReturnedQty,0)*100.0/s.TotalSoldQty>10;
GO
-- Q4: Customers with returns that do not yet have refunds
SELECT c.CustomerName,r.ReturnID,r.Reason FROM Customers c INNER JOIN Returns r ON c.CustomerID=r.CustomerID
LEFT JOIN Refunds f ON r.ReturnID=f.ReturnID WHERE f.RefundID IS NULL;
GO
-- Q5: Store or stores with highest refund total
SELECT s.StoreID,s.StoreName,SUM(f.RefundAmount) TotalRefund FROM Stores s
INNER JOIN Returns r ON s.StoreID=r.StoreID INNER JOIN Refunds f ON r.ReturnID=f.ReturnID
GROUP BY s.StoreID,s.StoreName HAVING SUM(f.RefundAmount)=(SELECT MAX(StoreTotal) FROM
(SELECT SUM(f2.RefundAmount) StoreTotal FROM Returns r2 INNER JOIN Refunds f2 ON r2.ReturnID=f2.ReturnID GROUP BY r2.StoreID) x);
GO
-- Q6: Employees and their managers (self join)
SELECT e.EmployeeName Employee,ISNULL(m.EmployeeName,'No Manager') Manager FROM Employees e LEFT JOIN Employees m ON e.ManagerID=m.EmployeeID;
GO
-- Q7: Every return with optional refund details
SELECT r.ReturnID,r.Reason,f.RefundAmount,ISNULL(f.RefundStatus,'No Refund Yet') RefundStatus
FROM Returns r LEFT JOIN Refunds f ON r.ReturnID=f.ReturnID;
GO
-- Q8: Every customer with any return records
SELECT c.CustomerName,r.ReturnID,r.Reason FROM Customers c LEFT JOIN Returns r ON c.CustomerID=r.CustomerID ORDER BY c.CustomerID;
GO
-- Q9: Products that have never been returned
SELECT p.ProductID,p.ProductName FROM Products p LEFT JOIN Returns r ON p.ProductID=r.ProductID WHERE r.ReturnID IS NULL;
GO
-- Q10: Every store and its refund total, including zero
SELECT s.StoreID,s.StoreName,ISNULL(SUM(f.RefundAmount),0) TotalRefund FROM Stores s
LEFT JOIN Returns r ON s.StoreID=r.StoreID LEFT JOIN Refunds f ON r.ReturnID=f.ReturnID
GROUP BY s.StoreID,s.StoreName ORDER BY TotalRefund DESC;
GO
-- Q11: Customers who submitted identified feedback
SELECT CustomerID,CustomerName FROM Customers WHERE CustomerID IN
(SELECT SubmittedByCustomerID FROM ReturnFeedback WHERE SubmittedByCustomerID IS NOT NULL);
GO
-- Q12: Customers who did not submit identified feedback (NOT EXISTS)
SELECT c.CustomerID,c.CustomerName FROM Customers c WHERE NOT EXISTS
(SELECT 1 FROM ReturnFeedback f WHERE f.SubmittedByCustomerID=c.CustomerID);
GO
-- Q13: Demonstration of NOT IN and NULL: this returns no rows because the subquery includes NULL
SELECT CustomerID,CustomerName FROM Customers WHERE CustomerID NOT IN
(SELECT SubmittedByCustomerID FROM ReturnFeedback);
GO
-- Q14: Stores whose refund total exceeds at least one other store total in the same region
SELECT s.StoreID,s.StoreName,SUM(f.RefundAmount) TotalRefund FROM Stores s
INNER JOIN Returns r ON s.StoreID=r.StoreID INNER JOIN Refunds f ON r.ReturnID=f.ReturnID
GROUP BY s.StoreID,s.StoreName,s.Region HAVING SUM(f.RefundAmount)>ANY
(SELECT SUM(f2.RefundAmount) FROM Stores s2 INNER JOIN Returns r2 ON s2.StoreID=r2.StoreID
INNER JOIN Refunds f2 ON r2.ReturnID=f2.ReturnID WHERE s2.Region=s.Region AND s2.StoreID<>s.StoreID GROUP BY s2.StoreID);
GO
-- Q15: Product refund totals above the average product refund total
SELECT p.ProductID,p.ProductName,SUM(f.RefundAmount) ProductRefund FROM Products p
INNER JOIN Returns r ON p.ProductID=r.ProductID INNER JOIN Refunds f ON r.ReturnID=f.ReturnID
GROUP BY p.ProductID,p.ProductName HAVING SUM(f.RefundAmount)>
(SELECT AVG(ProductTotal) FROM (SELECT SUM(f2.RefundAmount) ProductTotal FROM Returns r2
INNER JOIN Refunds f2 ON r2.ReturnID=f2.ReturnID GROUP BY r2.ProductID) x);
GO
-- Q16: Returns with feedback information using LEFT JOIN
SELECT r.ReturnID,r.Reason,f.Rating,f.Comments FROM Returns r LEFT JOIN ReturnFeedback f ON r.ReturnID=f.ReturnID;
GO
