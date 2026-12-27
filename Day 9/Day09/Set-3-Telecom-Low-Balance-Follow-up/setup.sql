IF DB_ID(N'Day9TelecomDB') IS NULL CREATE DATABASE Day9TelecomDB;
GO
USE Day9TelecomDB;
GO
DROP TABLE IF EXISTS dbo.NotificationLog;
DROP TABLE IF EXISTS dbo.RechargeHistory;
DROP TABLE IF EXISTS dbo.Subscribers;
DROP TABLE IF EXISTS dbo.RechargePlans;
GO

CREATE TABLE dbo.Subscribers
(
    SubscriberID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriberName NVARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(20) NOT NULL UNIQUE,
    SubscriberType VARCHAR(10) NOT NULL CHECK (SubscriberType IN ('Prepaid','Postpaid')),
    Balance DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (Balance>=0),
    PlanID INT NULL,
    ValidUntil DATE NULL,
    Status VARCHAR(15) NOT NULL DEFAULT 'Active'
);
CREATE TABLE dbo.RechargePlans
(
    PlanID INT IDENTITY(1,1) PRIMARY KEY,
    PlanName NVARCHAR(80) NOT NULL,
    Amount DECIMAL(12,2) NOT NULL CHECK (Amount>0),
    ValidityDays INT NOT NULL CHECK (ValidityDays>0),
    IsActive BIT NOT NULL DEFAULT 1
);
ALTER TABLE dbo.Subscribers ADD CONSTRAINT FK_Subscribers_Plans
FOREIGN KEY (PlanID) REFERENCES dbo.RechargePlans(PlanID);

CREATE TABLE dbo.RechargeHistory
(
    RechargeID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriberID INT NOT NULL REFERENCES dbo.Subscribers(SubscriberID),
    PlanID INT NOT NULL REFERENCES dbo.RechargePlans(PlanID),
    Amount DECIMAL(12,2) NOT NULL CHECK (Amount>0),
    RechargeDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    NewBalance DECIMAL(12,2) NOT NULL
);
CREATE TABLE dbo.NotificationLog
(
    NotificationID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriberID INT NOT NULL REFERENCES dbo.Subscribers(SubscriberID),
    Message NVARCHAR(250) NOT NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    IsRead BIT NOT NULL DEFAULT 0
);

INSERT dbo.RechargePlans(PlanName,Amount,ValidityDays)
VALUES ('Basic 28 Days',199,28),('Data Plus 56 Days',399,56),('Annual Lite',1499,365);

INSERT dbo.Subscribers(SubscriberName,PhoneNumber,SubscriberType,Balance,PlanID,ValidUntil,Status)
VALUES ('Divya','9000000101','Prepaid',25,1,DATEADD(DAY,15,CONVERT(date,GETDATE())),'Active'),
       ('Vikram','9000000102','Prepaid',75,2,DATEADD(DAY,30,CONVERT(date,GETDATE())),'Active'),
       ('Nisha','9000000103','Prepaid',10,1,DATEADD(DAY,5,CONVERT(date,GETDATE())),'Active'),
       ('Ramesh','9000000104','Postpaid',500,NULL,NULL,'Active');

INSERT dbo.RechargeHistory(SubscriberID,PlanID,Amount,RechargeDate,NewBalance)
VALUES (1,1,199,DATEADD(DAY,-20,SYSDATETIME()),25),
       (1,1,199,DATEADD(DAY,-50,SYSDATETIME()),40),
       (2,2,399,DATEADD(DAY,-10,SYSDATETIME()),75),
       (3,1,199,DATEADD(DAY,-5,SYSDATETIME()),10);
GO
