IF DB_ID('BankLoanDB') IS NOT NULL
BEGIN
 ALTER DATABASE BankLoanDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
 DROP DATABASE BankLoanDB;
END
GO
CREATE DATABASE BankLoanDB;
GO
USE BankLoanDB;
GO
CREATE TABLE Customers(CustomerID INT PRIMARY KEY,CustomerName VARCHAR(100) NOT NULL,City VARCHAR(50) NOT NULL,Email VARCHAR(100) UNIQUE NOT NULL);
CREATE TABLE Branches(BranchID INT PRIMARY KEY,BranchName VARCHAR(100) NOT NULL,City VARCHAR(50) NOT NULL,IFSCCode VARCHAR(20) UNIQUE NOT NULL);
CREATE TABLE Loans(LoanID INT PRIMARY KEY,CustomerID INT NOT NULL REFERENCES Customers(CustomerID),BranchID INT NOT NULL REFERENCES Branches(BranchID),LoanType VARCHAR(40) NOT NULL,LoanAmount DECIMAL(12,2) NOT NULL CHECK(LoanAmount>0),InterestRate DECIMAL(4,2) NOT NULL,StartDate DATE NOT NULL,Status VARCHAR(20) NOT NULL,OverdueInstalments INT NOT NULL DEFAULT 0);
CREATE TABLE Repayments(RepaymentID INT PRIMARY KEY,LoanID INT NOT NULL REFERENCES Loans(LoanID),PaymentDate DATE NOT NULL,AmountPaid DECIMAL(12,2) NOT NULL CHECK(AmountPaid>0),PaymentMode VARCHAR(20) NOT NULL);
CREATE TABLE Guarantors(GuarantorID INT PRIMARY KEY,GuarantorName VARCHAR(100) NOT NULL,Phone VARCHAR(20) NOT NULL,CustomerID INT NULL REFERENCES Customers(CustomerID));
CREATE TABLE LoanGuarantors(LoanID INT NOT NULL REFERENCES Loans(LoanID),GuarantorID INT NOT NULL REFERENCES Guarantors(GuarantorID),Relationship VARCHAR(30) NOT NULL,PRIMARY KEY(LoanID,GuarantorID));
GO
INSERT INTO Customers VALUES
(201,'Rajesh Sharma','Mumbai','rajesh@example.com'),(202,'Anita Desai','Pune','anita@example.com'),
(203,'Vikram Patel','Ahmedabad','vikram@example.com'),(204,'Kavita Rao','Bengaluru','kavita@example.com'),
(205,'Suresh Nair','Chennai','suresh@example.com'),(206,'Pooja Mehta','Mumbai','pooja@example.com'),(207,'Manoj Verma','Delhi','manoj@example.com');
INSERT INTO Branches VALUES
(1,'Mumbai Main Branch','Mumbai','BANK0001001'),(2,'Pune Central Branch','Pune','BANK0001002'),
(3,'Bengaluru Tech Branch','Bengaluru','BANK0001003'),(4,'Chennai South Branch','Chennai','BANK0001004'),(5,'Jaipur City Branch','Jaipur','BANK0001005');
INSERT INTO Loans VALUES
(5001,201,1,'Home Loan',2500000,8.50,'2025-01-01','Active',0),(5002,201,2,'Auto Loan',800000,9.20,'2025-04-01','Active',1),
(5003,202,1,'Business Loan',1500000,10.50,'2025-02-01','Overdue',4),(5004,202,3,'Personal Loan',300000,12.00,'2025-05-01','Active',0),
(5005,203,1,'Personal Loan',400000,11.50,'2025-03-01','Overdue',5),(5006,204,2,'Home Loan',3200000,8.40,'2024-12-01','Active',0),
(5007,205,3,'Education Loan',600000,9.00,'2026-09-01','Pending',0),(5008,206,2,'Business Loan',1200000,10.75,'2025-02-01','Overdue',4),
(5009,207,1,'Auto Loan',900000,9.50,'2025-06-01','Closed',0);
INSERT INTO Repayments VALUES
(1,5001,'2026-10-01',25000,'ECS'),(2,5001,'2026-11-01',25000,'UPI'),(3,5002,'2026-11-05',18000,'NEFT'),
(4,5003,'2026-09-01',30000,'ECS'),(5,5003,'2026-10-01',30000,'ECS'),(6,5004,'2026-11-10',12000,'UPI'),
(7,5005,'2026-10-15',15000,'Cash'),(8,5006,'2026-11-12',32000,'ECS'),(9,5008,'2026-09-20',28000,'NEFT'),
(10,5009,'2026-11-15',45000,'UPI');
INSERT INTO Guarantors VALUES
(301,'Vikram Patel','9825200203',203),(302,'Kavita Rao','9845200204',204),(303,'Ramesh Iyer','9840999303',NULL),
(304,'Sunita Joshi','9822999304',NULL),(305,'Rajesh Sharma','9820200201',201);
INSERT INTO LoanGuarantors VALUES
(5001,301,'Business Partner'),(5003,302,'Colleague'),(5005,303,'Father'),(5006,305,'Friend'),(5007,304,'Aunt');
GO
SELECT 'Customers' TableName,COUNT(*) TotalRows FROM Customers
UNION ALL SELECT 'Branches',COUNT(*) FROM Branches UNION ALL SELECT 'Loans',COUNT(*) FROM Loans
UNION ALL SELECT 'Repayments',COUNT(*) FROM Repayments UNION ALL SELECT 'Guarantors',COUNT(*) FROM Guarantors
UNION ALL SELECT 'LoanGuarantors',COUNT(*) FROM LoanGuarantors;
GO
