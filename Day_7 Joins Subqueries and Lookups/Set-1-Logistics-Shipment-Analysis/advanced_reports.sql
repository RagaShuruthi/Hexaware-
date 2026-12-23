USE LogisticsDB;
GO
-- Q1: Shipment details with customer names
SELECT s.ShipmentID,c.CustomerName,s.ShipmentDate,s.ShippingCost,s.Status
FROM Shipments s INNER JOIN Customers c ON s.CustomerID=c.CustomerID ORDER BY s.ShipmentID;
GO
-- Q2: Shipment details with carrier information
SELECT s.ShipmentID,cr.CarrierName,cr.ServiceType,s.DelayDays,s.Status
FROM Shipments s INNER JOIN Carriers cr ON s.CarrierID=cr.CarrierID ORDER BY s.ShipmentID;
GO
-- Q3: Shipments delayed more than two days
SELECT s.ShipmentID,cr.CarrierName,s.DelayDays,s.Status
FROM Shipments s INNER JOIN Carriers cr ON s.CarrierID=cr.CarrierID
WHERE s.DelayDays>2 ORDER BY s.DelayDays DESC;
GO
-- Q4: Source and destination hub names (same table joined twice)
SELECT s.ShipmentID,src.HubName SourceHub,dst.HubName DestinationHub
FROM Shipments s INNER JOIN Hubs src ON s.SourceHubID=src.HubID
INNER JOIN Hubs dst ON s.DestHubID=dst.HubID ORDER BY s.ShipmentID;
GO
-- Q5: Hubs without outbound shipments
SELECT h.HubID,h.HubName FROM Hubs h LEFT JOIN Shipments s ON h.HubID=s.SourceHubID
WHERE s.ShipmentID IS NULL;
GO
-- Q6: All customers, including customers without shipments
SELECT c.CustomerID,c.CustomerName,s.ShipmentID,s.Status
FROM Customers c LEFT JOIN Shipments s ON c.CustomerID=s.CustomerID ORDER BY c.CustomerID;
GO
-- Q7: Shipments and their delivery events
SELECT s.ShipmentID,s.Status,e.EventType,e.EventTime
FROM Shipments s LEFT JOIN DeliveryEvents e ON s.ShipmentID=e.ShipmentID ORDER BY s.ShipmentID;
GO
-- Q8: Employees and their supervisors (self join)
SELECT e.EmployeeName Employee,ISNULL(m.EmployeeName,'No Supervisor') Supervisor
FROM Employees e LEFT JOIN Employees m ON e.SupervisorID=m.EmployeeID;
GO
-- Q9: Shipments that do not have any tracking event
SELECT s.ShipmentID,s.Status FROM Shipments s LEFT JOIN DeliveryEvents e ON s.ShipmentID=e.ShipmentID
WHERE e.EventID IS NULL;
GO
-- Q10: Full outer join of hubs and outbound shipments
SELECT h.HubName,s.ShipmentID,s.Status FROM Hubs h FULL OUTER JOIN Shipments s ON h.HubID=s.SourceHubID;
GO
-- Q11: Customers whose shipments go to destination hubs 4 or 5 (IN)
SELECT CustomerID,CustomerName FROM Customers WHERE CustomerID IN
(SELECT CustomerID FROM Shipments WHERE DestHubID IN (4,5));
GO
-- Q12: Customers with at least one shipment (EXISTS)
SELECT c.CustomerID,c.CustomerName FROM Customers c WHERE EXISTS
(SELECT 1 FROM Shipments s WHERE s.CustomerID=c.CustomerID);
GO
-- Q13: Carriers whose standard delay is greater than at least one shipment delay (ANY)
SELECT CarrierName,CarrierDelayDays FROM Carriers WHERE CarrierDelayDays>ANY
(SELECT DelayDays FROM Shipments);
GO
-- Q14: Carriers whose standard delay is greater than every shipment delay (ALL)
SELECT CarrierName,CarrierDelayDays FROM Carriers WHERE CarrierDelayDays>ALL
(SELECT DelayDays FROM Shipments);
GO
-- Q15: Customers whose total distinct destinations equal the number of hubs
SELECT c.CustomerID,c.CustomerName FROM Customers c WHERE
(SELECT COUNT(DISTINCT DestHubID) FROM Shipments s WHERE s.CustomerID=c.CustomerID)=(SELECT COUNT(*) FROM Hubs);
GO
-- Q16: Carriers whose average shipment delay is above the overall average
SELECT cr.CarrierName,AVG(CAST(s.DelayDays AS DECIMAL(6,2))) AverageDelay
FROM Carriers cr INNER JOIN Shipments s ON cr.CarrierID=s.CarrierID
GROUP BY cr.CarrierName HAVING AVG(CAST(s.DelayDays AS DECIMAL(6,2)))>(SELECT AVG(CAST(DelayDays AS DECIMAL(6,2))) FROM Shipments);
GO
-- Q17: Second-highest shipping cost for each destination hub
SELECT s.DestHubID,s.ShipmentID,s.ShippingCost FROM Shipments s
WHERE s.ShippingCost=(SELECT MAX(s2.ShippingCost) FROM Shipments s2 WHERE s2.DestHubID=s.DestHubID
AND s2.ShippingCost<(SELECT MAX(s3.ShippingCost) FROM Shipments s3 WHERE s3.DestHubID=s.DestHubID));
GO
