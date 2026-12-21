USE BankBranchDB;
GO

INSERT INTO Customers (CustomerName, Email, Phone) VALUES
('Arun Kumar', 'arun@email.com', '9876500001'),
('Priya S', 'priya@email.com', '9876500002'),
('Karthik R', 'karthik@email.com', '9876500003'),
('Divya M', 'divya@email.com', '9876500004'),
('Vijay P', 'vijay@email.com', '9876500005'),
('Meena K', 'meena@email.com', '9876500006');

INSERT INTO CustomerAddresses
(CustomerID, AddressType, AddressLine, City, StateName, PostalCode) VALUES
(1, 'Home', '12 Lake Road', 'Chennai', 'Tamil Nadu', '600001'),
(1, 'Office', '20 Mount Road', 'Chennai', 'Tamil Nadu', '600002'),
(2, 'Home', '5 Gandhi Street', 'Coimbatore', 'Tamil Nadu', '641001'),
(3, 'Home', '8 Park Street', 'Bengaluru', 'Karnataka', '560001'),
(4, 'Home', '10 Anna Nagar', 'Madurai', 'Tamil Nadu', '625001'),
(5, 'Home', '22 Main Road', 'Salem', 'Tamil Nadu', '636001'),
(6, 'Home', '4 Temple Street', 'Vellore', 'Tamil Nadu', '632001');

INSERT INTO Branches (BranchName, IFSCCode, BranchCity) VALUES
('Chennai Main Branch', 'BANK0001001', 'Chennai'),
('Coimbatore Branch', 'BANK0001002', 'Coimbatore'),
('Bengaluru Branch', 'BANK0001003', 'Bengaluru');

INSERT INTO RelationshipManagers (ManagerName, ManagerEmail) VALUES
('Ramesh', 'ramesh@bank.com'),
('Anitha', 'anitha@bank.com'),
('Suresh', 'suresh@bank.com');

INSERT INTO Accounts
(AccountNumber, CustomerID, BranchID, ManagerID, AccountType, Balance, OpenDate) VALUES
('ACC1001', 1, 1, 1, 'Savings', 25000, '2026-07-05'),
('ACC1002', 2, 2, 2, 'Savings', 18000, '2026-07-15'),
('ACC1003', 3, 3, 3, 'Current', 75000, '2026-08-10'),
('ACC1004', 4, 1, 1, 'Savings', 12000, '2026-08-20'),
('ACC1005', 5, 2, 2, 'Salary', 9000, '2026-09-02'),
('ACC1006', 6, 1, 3, 'Savings', 3000, '2026-09-12'),
('ACC1007', 1, 3, 2, 'Current', 45000, '2026-10-05'),
('ACC1008', 2, 1, 1, 'Savings', 6000, '2026-11-11'),
('ACC1009', 3, 2, 3, 'Salary', 15000, '2026-06-18'),
('ACC1010', 4, 3, 2, 'Savings', 22000, '2026-05-25');

SELECT * FROM Customers;
SELECT * FROM CustomerAddresses;
SELECT * FROM Branches;
SELECT * FROM RelationshipManagers;
SELECT * FROM Accounts;
