USE Day9InsuranceDB;
GO
CREATE OR ALTER VIEW dbo.vw_policy_due
AS
SELECT p.PolicyID,p.PolicyType,p.Premium,p.RenewalDate,p.Status,
       c.CustomerID,c.CustomerName,c.Email,c.Phone,
       a.AgentID,a.AgentName
FROM dbo.Policies p
JOIN dbo.InsuranceCustomers c ON c.CustomerID=p.CustomerID
JOIN dbo.Agents a ON a.AgentID=p.AgentID
WHERE p.RenewalDate >= CONVERT(date,GETDATE())
  AND p.RenewalDate <= DATEADD(DAY,30,CONVERT(date,GETDATE()))
  AND p.Status='Active';
GO
-- Deliberately excludes sensitive/internal fields such as claim details and
-- customer identifiers beyond the business key; extend column hiding as needed.
SELECT * FROM dbo.vw_policy_due;
GO
