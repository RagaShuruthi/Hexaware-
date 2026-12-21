CREATE DATABASE BankBranchDB;
GO

USE BankBranchDB;
GO

CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) NOT NULL
);

CREATE TABLE CustomerAddresses (
    CustomerID INT NOT NULL,
    AddressType VARCHAR(20) NOT NULL,
    AddressLine VARCHAR(150) NOT NULL,
    City VARCHAR(50) NOT NULL,
    StateName VARCHAR(50) NOT NULL,
    PostalCode VARCHAR(10) NOT NULL,
    CONSTRAINT PK_CustomerAddresses PRIMARY KEY (CustomerID, AddressType),
    CONSTRAINT FK_Address_Customer FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
        ON DELETE CASCADE
);

CREATE TABLE Branches (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    IFSCCode VARCHAR(20) NOT NULL UNIQUE,
    BranchCity VARCHAR(50) NOT NULL
);

CREATE TABLE RelationshipManagers (
    ManagerID INT IDENTITY(1,1) PRIMARY KEY,
    ManagerName VARCHAR(100) NOT NULL,
    ManagerEmail VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Accounts (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    AccountNumber VARCHAR(20) NOT NULL UNIQUE,
    CustomerID INT NOT NULL,
    BranchID INT NOT NULL,
    ManagerID INT NOT NULL,
    AccountType VARCHAR(20) NOT NULL,
    Balance DECIMAL(12,2) NOT NULL,
    OpenDate DATE NOT NULL,
    CONSTRAINT FK_Account_Customer FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),
    CONSTRAINT FK_Account_Branch FOREIGN KEY (BranchID)
        REFERENCES Branches(BranchID),
    CONSTRAINT FK_Account_Manager FOREIGN KEY (ManagerID)
        REFERENCES RelationshipManagers(ManagerID),
    CONSTRAINT CK_Account_Type CHECK (AccountType IN ('Savings', 'Current', 'Salary')),
    CONSTRAINT CK_Savings_Balance CHECK (AccountType <> 'Savings' OR Balance >= 0)
);
GO
