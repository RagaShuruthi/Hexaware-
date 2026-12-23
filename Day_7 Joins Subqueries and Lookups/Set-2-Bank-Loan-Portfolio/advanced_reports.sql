USE BankLoanDB;
GO

SELECT l.LoanID,c.CustomerName,l.LoanType,l.LoanAmount,l.Status FROM Loans l
INNER JOIN Customers c ON l.CustomerID=c.CustomerID ORDER BY l.LoanID;
GO

SELECT l.LoanID,b.BranchName,b.City,l.LoanType,l.LoanAmount FROM Loans l
INNER JOIN Branches b ON l.BranchID=b.BranchID;
GO

SELECT l.LoanID,c.CustomerName,b.BranchName,l.OverdueInstalments FROM Loans l
INNER JOIN Customers c ON l.CustomerID=c.CustomerID INNER JOIN Branches b ON l.BranchID=b.BranchID
WHERE l.OverdueInstalments>3 ORDER BY l.OverdueInstalments DESC;
GO
  
SELECT c.CustomerID,c.CustomerName,COUNT(DISTINCT l.BranchID) BranchCount
FROM Customers c INNER JOIN Loans l ON c.CustomerID=l.CustomerID
GROUP BY c.CustomerID,c.CustomerName HAVING COUNT(DISTINCT l.BranchID)>1;
GO
  
SELECT DISTINCT g.GuarantorName,l1.LoanID GuaranteedLoanID,l2.LoanID OwnLoanID,c.CustomerName
FROM LoanGuarantors lg INNER JOIN Guarantors g ON lg.GuarantorID=g.GuarantorID
INNER JOIN Loans l1 ON lg.LoanID=l1.LoanID INNER JOIN Loans l2 ON g.CustomerID=l2.CustomerID
INNER JOIN Customers c ON l2.CustomerID=c.CustomerID WHERE l1.LoanID<>l2.LoanID;
GO
  
SELECT b.BranchID,b.BranchName FROM Branches b LEFT JOIN Loans l ON b.BranchID=l.BranchID WHERE l.LoanID IS NULL;
GO
  
SELECT l.LoanID,l.LoanType,r.RepaymentID,r.PaymentDate,r.AmountPaid FROM Loans l
LEFT JOIN Repayments r ON l.LoanID=r.LoanID ORDER BY l.LoanID;
GO

SELECT c.CustomerID,c.CustomerName,COUNT(l.LoanID) LoanCount,SUM(l.LoanAmount) TotalLoanAmount
FROM Customers c INNER JOIN Loans l ON c.CustomerID=l.CustomerID GROUP BY c.CustomerID,c.CustomerName;
GO
  
SELECT l.LoanID,l.LoanType,l.Status FROM Loans l LEFT JOIN Repayments r ON l.LoanID=r.LoanID WHERE r.RepaymentID IS NULL;
GO

SELECT c.CustomerName,l.LoanID,ISNULL(g.GuarantorName,'No Guarantor') GuarantorName
FROM Customers c INNER JOIN Loans l ON c.CustomerID=l.CustomerID
LEFT JOIN LoanGuarantors lg ON l.LoanID=lg.LoanID LEFT JOIN Guarantors g ON lg.GuarantorID=g.GuarantorID;
GO

SELECT c.CustomerID,c.CustomerName FROM Customers c WHERE EXISTS(SELECT 1 FROM Loans l WHERE l.CustomerID=c.CustomerID);
GO

SELECT c.CustomerID,c.CustomerName FROM Customers c WHERE NOT EXISTS(SELECT 1 FROM Loans l WHERE l.CustomerID=c.CustomerID);
GO

SELECT LoanID,LoanType,LoanAmount FROM Loans WHERE LoanAmount>(SELECT AVG(LoanAmount) FROM Loans);
GO

SELECT l.LoanID,l.BranchID,l.LoanAmount FROM Loans l WHERE l.LoanAmount>
(SELECT AVG(l2.LoanAmount) FROM Loans l2 WHERE l2.BranchID=l.BranchID);
GO

SELECT c.CustomerID,c.CustomerName,SUM(l.LoanAmount) TotalExposure FROM Customers c
INNER JOIN Loans l ON c.CustomerID=l.CustomerID GROUP BY c.CustomerID,c.CustomerName
HAVING SUM(l.LoanAmount)>(SELECT AVG(CustomerTotal) FROM (SELECT SUM(LoanAmount) CustomerTotal FROM Loans GROUP BY CustomerID) x);
GO

SELECT DISTINCT b.BranchName FROM Branches b INNER JOIN Loans l ON b.BranchID=l.BranchID
WHERE l.LoanAmount>ANY(SELECT LoanAmount FROM Loans WHERE BranchID=3);
GO

SELECT b.BranchID,b.BranchName,SUM(l.LoanAmount) TotalLending FROM Branches b
INNER JOIN Loans l ON b.BranchID=l.BranchID GROUP BY b.BranchID,b.BranchName
HAVING SUM(l.LoanAmount)>ALL(SELECT SUM(LoanAmount) FROM Loans GROUP BY BranchID HAVING BranchID<>b.BranchID);
GO
