USE BankBranchDB;
GO

-- View all accounts
SELECT * FROM Accounts;

-- Update an account balance
UPDATE Accounts
SET Balance = 28000
WHERE AccountNumber = 'ACC1001';

SELECT * FROM Accounts
WHERE AccountNumber = 'ACC1001';

-- Delete one sample account
DELETE FROM Accounts
WHERE AccountNumber = 'ACC1010';

SELECT * FROM Accounts;

-- AND: accounts with balance above 10000 and savings type
SELECT * FROM Accounts
WHERE Balance > 10000 AND AccountType = 'Savings';

-- OR: accounts in either of the selected branches
SELECT * FROM Accounts
WHERE BranchID = 1 OR BranchID = 2;

-- IN: accounts belonging to selected account types
SELECT * FROM Accounts
WHERE AccountType IN ('Savings', 'Salary');

-- BETWEEN: accounts with balances in the given range
SELECT * FROM Accounts
WHERE Balance BETWEEN 5000 AND 30000;

-- Accounts opened in the last completed calendar quarter
-- and with balance above 5000
SELECT * FROM Accounts
WHERE OpenDate >= DATEADD(QUARTER, DATEDIFF(QUARTER, 0, GETDATE()) - 1, 0)
  AND OpenDate < DATEADD(QUARTER, DATEDIFF(QUARTER, 0, GETDATE()), 0)
  AND Balance > 5000;
