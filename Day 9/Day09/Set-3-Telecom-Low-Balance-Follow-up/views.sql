USE Day9TelecomDB;
GO
CREATE OR ALTER VIEW dbo.vw_prepaid_subscribers
AS
SELECT SubscriberID,SubscriberName,PhoneNumber,Balance,PlanID,ValidUntil,Status
FROM dbo.Subscribers
WHERE SubscriberType='Prepaid';
GO

CREATE OR ALTER VIEW dbo.vw_recharge_summary
AS
SELECT s.SubscriberID,s.SubscriberName,s.PhoneNumber,
       COUNT(r.RechargeID) AS RechargeCount,
       COALESCE(SUM(r.Amount),0) AS TotalRecharged,
       MAX(r.RechargeDate) AS LastRechargeDate
FROM dbo.Subscribers s
LEFT JOIN dbo.RechargeHistory r ON r.SubscriberID=s.SubscriberID
WHERE s.SubscriberType='Prepaid'
GROUP BY s.SubscriberID,s.SubscriberName,s.PhoneNumber;
GO
-- Row-level hiding: this view exposes prepaid subscribers only. Grant reporting
-- users SELECT on the view, not on the underlying Subscribers table.
-- Example: GRANT SELECT ON dbo.vw_prepaid_subscribers TO [ReportingUser];
SELECT * FROM dbo.vw_prepaid_subscribers;
SELECT * FROM dbo.vw_recharge_summary;
GO
