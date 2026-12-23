USE LogisticsDB;
GO
  
SELECT s.ShipmentID,c.CustomerName,s.ShipmentDate,s.ShippingCost,s.Status
FROM Shipments s INNER JOIN Customers c ON s.CustomerID=c.CustomerID ORDER BY s.ShipmentID;
GO

SELECT s.ShipmentID,cr.CarrierName,cr.ServiceType,s.DelayDays,s.Status
FROM Shipments s INNER JOIN Carriers cr ON s.CarrierID=cr.CarrierID ORDER BY s.ShipmentID;
GO

SELECT s.ShipmentID,cr.CarrierName,s.DelayDays,s.Status
FROM Shipments s INNER JOIN Carriers cr ON s.CarrierID=cr.CarrierID
WHERE s.DelayDays>2 ORDER BY s.DelayDays DESC;
GO

SELECT s.ShipmentID,src.HubName SourceHub,dst.HubName DestinationHub
FROM Shipments s INNER JOIN Hubs src ON s.SourceHubID=src.HubID
INNER JOIN Hubs dst ON s.DestHubID=dst.HubID ORDER BY s.ShipmentID;
GO

SELECT h.HubID,h.HubName FROM Hubs h LEFT JOIN Shipments s ON h.HubID=s.SourceHubID
WHERE s.ShipmentID IS NULL;
GO
-- Q6: All customers, including customers without shipments
SELECT c.CustomerID,c.CustomerName,s.ShipmentID,s.Status
FROM Customers c LEFT JOIN Shipments s ON c.CustomerID=s.CustomerID ORDER BY c.CustomerID;
GO

SELECT s.ShipmentID,s.Status,e.EventType,e.EventTime
FROM Shipments s LEFT JOIN DeliveryEvents e ON s.ShipmentID=e.ShipmentID ORDER BY s.ShipmentID;
GO

SELECT e.EmployeeName Employee,ISNULL(m.EmployeeName,'No Supervisor') Supervisor
FROM Employees e LEFT JOIN Employees m ON e.SupervisorID=m.EmployeeID;
GO

SELECT s.ShipmentID,s.Status FROM Shipments s LEFT JOIN DeliveryEvents e ON s.ShipmentID=e.ShipmentID
WHERE e.EventID IS NULL;
GO

SELECT h.HubName,s.ShipmentID,s.Status FROM Hubs h FULL OUTER JOIN Shipments s ON h.HubID=s.SourceHubID;
GO

SELECT CustomerID,CustomerName FROM Customers WHERE CustomerID IN
(SELECT CustomerID FROM Shipments WHERE DestHubID IN (4,5));
GO

SELECT c.CustomerID,c.CustomerName FROM Customers c WHERE EXISTS
(SELECT 1 FROM Shipments s WHERE s.CustomerID=c.CustomerID);
GO

SELECT CarrierName,CarrierDelayDays FROM Carriers WHERE CarrierDelayDays>ANY
(SELECT DelayDays FROM Shipments);
GO

SELECT CarrierName,CarrierDelayDays FROM Carriers WHERE CarrierDelayDays>ALL
(SELECT DelayDays FROM Shipments);
GO

SELECT c.CustomerID,c.CustomerName FROM Customers c WHERE
(SELECT COUNT(DISTINCT DestHubID) FROM Shipments s WHERE s.CustomerID=c.CustomerID)=(SELECT COUNT(*) FROM Hubs);
GO

SELECT cr.CarrierName,AVG(CAST(s.DelayDays AS DECIMAL(6,2))) AverageDelay
FROM Carriers cr INNER JOIN Shipments s ON cr.CarrierID=s.CarrierID
GROUP BY cr.CarrierName HAVING AVG(CAST(s.DelayDays AS DECIMAL(6,2)))>(SELECT AVG(CAST(DelayDays AS DECIMAL(6,2))) FROM Shipments);
GO

SELECT s.DestHubID,s.ShipmentID,s.ShippingCost FROM Shipments s
WHERE s.ShippingCost=(SELECT MAX(s2.ShippingCost) FROM Shipments s2 WHERE s2.DestHubID=s.DestHubID
AND s2.ShippingCost<(SELECT MAX(s3.ShippingCost) FROM Shipments s3 WHERE s3.DestHubID=s.DestHubID));
GO
