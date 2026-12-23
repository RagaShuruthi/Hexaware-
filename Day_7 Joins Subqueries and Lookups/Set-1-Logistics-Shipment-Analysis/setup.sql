IF DB_ID('LogisticsDB') IS NOT NULL
BEGIN
 ALTER DATABASE LogisticsDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
 DROP DATABASE LogisticsDB;
END
GO
CREATE DATABASE LogisticsDB;
GO
USE LogisticsDB;
GO
CREATE TABLE Customers(CustomerID INT PRIMARY KEY, CustomerName VARCHAR(100) NOT NULL, City VARCHAR(50) NOT NULL, Email VARCHAR(100) UNIQUE NOT NULL);
CREATE TABLE Hubs(HubID INT PRIMARY KEY, HubName VARCHAR(100) NOT NULL, City VARCHAR(50) NOT NULL, Region VARCHAR(30) NOT NULL);
CREATE TABLE Carriers(CarrierID INT PRIMARY KEY, CarrierName VARCHAR(100) NOT NULL, ServiceType VARCHAR(30) NOT NULL, CarrierDelayDays INT NOT NULL CHECK(CarrierDelayDays>=0));
CREATE TABLE Employees(EmployeeID INT PRIMARY KEY, EmployeeName VARCHAR(100) NOT NULL, JobTitle VARCHAR(50) NOT NULL, HubID INT NOT NULL REFERENCES Hubs(HubID), SupervisorID INT NULL REFERENCES Employees(EmployeeID));
CREATE TABLE Shipments(ShipmentID INT PRIMARY KEY, CustomerID INT NOT NULL REFERENCES Customers(CustomerID), CarrierID INT NOT NULL REFERENCES Carriers(CarrierID), SourceHubID INT NOT NULL REFERENCES Hubs(HubID), DestHubID INT NOT NULL REFERENCES Hubs(HubID), ShipmentDate DATE NOT NULL, DeliveryDate DATE NULL, ShippingCost DECIMAL(10,2) NOT NULL CHECK(ShippingCost>0), DelayDays INT NOT NULL CHECK(DelayDays>=0), Status VARCHAR(30) NOT NULL);
CREATE TABLE DeliveryEvents(EventID INT PRIMARY KEY, ShipmentID INT NOT NULL REFERENCES Shipments(ShipmentID), HubID INT NOT NULL REFERENCES Hubs(HubID), EventTime DATETIME NOT NULL, EventType VARCHAR(50) NOT NULL, Remarks VARCHAR(150) NULL);
GO
INSERT INTO Customers VALUES
(101,'Asha Logistics Pvt Ltd','Chennai','asha@example.com'),(102,'Bharat Retail Co','Mumbai','bharat@example.com'),
(103,'Crest Electronics','Bengaluru','crest@example.com'),(104,'Delta Pharma','Hyderabad','delta@example.com'),
(105,'Evergreen Foods','Delhi','evergreen@example.com'),(106,'Zenith Textiles','Kolkata','zenith@example.com');
INSERT INTO Hubs VALUES
(1,'Chennai Central Hub','Chennai','South'),(2,'Mumbai West Hub','Mumbai','West'),
(3,'Bengaluru Tech Hub','Bengaluru','South'),(4,'Delhi North Hub','Delhi','North'),(5,'Hyderabad South Hub','Hyderabad','South');
INSERT INTO Carriers VALUES
(1,'SwiftExpress','Express',1),(2,'BlueCargo','Standard',3),(3,'FastTrack Freight','Priority',2),(4,'MetroHaul','Economy',6);
INSERT INTO Employees VALUES (1,'Ravi Kumar','Operations Director',1,NULL);
INSERT INTO Employees VALUES (2,'Meera Nair','Hub Manager',1,1),(3,'Arjun Verma','Hub Manager',2,1),(4,'Priya Menon','Dispatch Coordinator',1,2),(5,'Karthik Rao','Dispatch Coordinator',2,3);
INSERT INTO Shipments VALUES
(1001,101,1,1,1,'2026-11-01','2026-11-02',1200,0,'Delivered'),
(1002,101,1,1,2,'2026-11-02','2026-11-05',2500,1,'Delivered'),
(1003,101,2,2,3,'2026-11-03','2026-11-09',2200,3,'Delayed'),
(1004,101,4,2,4,'2026-11-04','2026-11-13',3100,5,'Delayed'),
(1005,102,2,3,5,'2026-11-05','2026-11-12',2100,4,'Delayed'),
(1006,102,1,1,1,'2026-11-06','2026-11-08',1800,1,'Delivered'),
(1007,103,3,2,2,'2026-11-07','2026-11-11',1900,2,'Delivered'),
(1008,103,3,3,3,'2026-11-08','2026-11-10',1600,0,'Delivered'),
(1009,104,4,1,4,'2026-11-09','2026-11-17',2700,4,'Delayed'),
(1010,104,2,2,5,'2026-11-10','2026-11-16',1400,3,'Delayed'),
(1011,105,1,3,1,'2026-11-11',NULL,950,0,'Pending'),
(1012,106,3,1,2,'2026-11-12',NULL,1500,1,'Pending');
INSERT INTO DeliveryEvents VALUES
(1,1001,1,'2026-11-01T09:00:00','Picked Up','Collected from sender'),
(2,1001,1,'2026-11-02T14:30:00','Delivered','Signed by receiver'),
(3,1002,1,'2026-11-02T10:00:00','Dispatched','Left Chennai hub'),
(4,1002,2,'2026-11-05T16:00:00','Delivered','Delivered at Mumbai'),
(5,1003,2,'2026-11-03T11:00:00','Dispatched','Left Mumbai hub'),
(6,1003,3,'2026-11-07T18:00:00','Held at Hub','Weather delay'),
(7,1004,2,'2026-11-04T08:30:00','Picked Up','Loaded onto truck'),
(8,1004,4,'2026-11-13T17:45:00','Delivered','Highway closure'),
(9,1006,1,'2026-11-08T13:00:00','Delivered','On time'),
(10,1009,4,'2026-11-17T19:00:00','Delivered','Traffic delay');
GO
SELECT 'Customers' TableName,COUNT(*) TotalRows FROM Customers
UNION ALL SELECT 'Hubs',COUNT(*) FROM Hubs
UNION ALL SELECT 'Carriers',COUNT(*) FROM Carriers
UNION ALL SELECT 'Employees',COUNT(*) FROM Employees
UNION ALL SELECT 'Shipments',COUNT(*) FROM Shipments
UNION ALL SELECT 'DeliveryEvents',COUNT(*) FROM DeliveryEvents;
GO
