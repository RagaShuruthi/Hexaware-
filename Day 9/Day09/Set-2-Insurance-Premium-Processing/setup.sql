IF DB_ID(N'Day9InsuranceDB') IS NULL CREATE DATABASE Day9InsuranceDB;
GO
USE Day9InsuranceDB;
GO
DROP TABLE IF EXISTS dbo.PolicyAudit;
DROP TABLE IF EXISTS dbo.Claims;
DROP TABLE IF EXISTS dbo.Policies;
DROP TABLE IF EXISTS dbo.Agents;
DROP TABLE IF EXISTS dbo.InsuranceCustomers;
GO

CREATE TABLE dbo.InsuranceCustomers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) NULL,
    Phone NVARCHAR(30) NULL
);
CREATE TABLE dbo.Agents
(
    AgentID INT IDENTITY(1,1) PRIMARY KEY,
    AgentName NVARCHAR(100) NOT NULL
);
CREATE TABLE dbo.Policies
(
    PolicyID INT IDENTITY(1001,1) PRIMARY KEY,
    CustomerID INT NOT NULL REFERENCES dbo.InsuranceCustomers(CustomerID),
    AgentID INT NOT NULL REFERENCES dbo.Agents(AgentID),
    PolicyType NVARCHAR(50) NOT NULL,
    Premium DECIMAL(12,2) NOT NULL CHECK (Premium >= 0),
    RenewalDate DATE NOT NULL,
    Status VARCHAR(20) NOT NULL CHECK (Status IN ('Active','Lapsed','Cancelled')),
    NoClaimYears INT NOT NULL DEFAULT 0 CHECK (NoClaimYears >= 0)
);
CREATE TABLE dbo.Claims
(
    ClaimID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyID INT NOT NULL REFERENCES dbo.Policies(PolicyID),
    ClaimDate DATE NOT NULL,
    ClaimStatus VARCHAR(20) NOT NULL CHECK (ClaimStatus IN ('Pending','Approved','Rejected','Closed'))
);
CREATE TABLE dbo.PolicyAudit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyID INT NOT NULL,
    ActionName NVARCHAR(50) NOT NULL,
    OldPremium DECIMAL(12,2) NULL,
    NewPremium DECIMAL(12,2) NULL,
    ActionDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Details NVARCHAR(250) NULL
);

INSERT dbo.InsuranceCustomers(CustomerName,Email,Phone)
VALUES ('Meera','meera@example.com','9000000001'),
       ('Arun','arun@example.com','9000000002');
INSERT dbo.Agents(AgentName) VALUES ('Agent Priya'),('Agent Rahul');
INSERT dbo.Policies(CustomerID,AgentID,PolicyType,Premium,RenewalDate,Status,NoClaimYears)
VALUES (1,1,'Health',12000,DATEADD(DAY,20,CONVERT(date,GETDATE())),'Active',3),
       (2,1,'Vehicle',8500,DATEADD(DAY,10,CONVERT(date,GETDATE())),'Active',1),
       (1,2,'Life',15000,DATEADD(DAY,-5,CONVERT(date,GETDATE())),'Active',0),
       (2,2,'Health',11000,DATEADD(DAY,-10,CONVERT(date,GETDATE())),'Active',2);
INSERT dbo.Claims(PolicyID,ClaimDate,ClaimStatus)
VALUES (1001,DATEADD(DAY,-2,CONVERT(date,GETDATE())),'Pending'),
       (1003,DATEADD(DAY,-90,CONVERT(date,GETDATE())),'Closed');
GO
