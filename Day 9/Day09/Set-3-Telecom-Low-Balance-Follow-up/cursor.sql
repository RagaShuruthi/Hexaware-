USE Day9TelecomDB;
GO
CREATE OR ALTER PROCEDURE dbo.usp_NotifyLowBalance_Cursor
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @SubscriberID INT,@Balance DECIMAL(12,2);

    DECLARE subscriber_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT SubscriberID,Balance
        FROM dbo.Subscribers
        WHERE SubscriberType='Prepaid' AND Balance<50
          AND NOT EXISTS
          (SELECT 1 FROM dbo.NotificationLog n
           WHERE n.SubscriberID=Subscribers.SubscriberID
             AND n.IsRead=0
             AND n.CreatedAt>=CONVERT(date,GETDATE()));

    OPEN subscriber_cursor;
    FETCH NEXT FROM subscriber_cursor INTO @SubscriberID,@Balance;
    WHILE @@FETCH_STATUS=0
    BEGIN
        INSERT dbo.NotificationLog(SubscriberID,Message)
        VALUES (@SubscriberID,
                CONCAT(N'Your prepaid balance is ',CONVERT(NVARCHAR(30),@Balance),
                       N'. Please recharge soon.'));
        FETCH NEXT FROM subscriber_cursor INTO @SubscriberID,@Balance;
    END
    CLOSE subscriber_cursor;
    DEALLOCATE subscriber_cursor;
END;
GO

CREATE OR ALTER PROCEDURE dbo.usp_NotifyLowBalance_SetBased
AS
BEGIN
    SET NOCOUNT ON;
    INSERT dbo.NotificationLog(SubscriberID,Message)
    SELECT s.SubscriberID,
           CONCAT(N'Your prepaid balance is ',CONVERT(NVARCHAR(30),s.Balance),
                  N'. Please recharge soon.')
    FROM dbo.Subscribers s
    WHERE s.SubscriberType='Prepaid' AND s.Balance<50
      AND NOT EXISTS
      (SELECT 1 FROM dbo.NotificationLog n
       WHERE n.SubscriberID=s.SubscriberID
         AND n.IsRead=0
         AND n.CreatedAt>=CONVERT(date,GETDATE()));
END;
GO

-- Basic elapsed-time measurement: run each procedure separately after clearing
-- today's unread notifications between tests; record the printed duration.
-- SET STATISTICS TIME ON;
-- EXEC dbo.usp_NotifyLowBalance_Cursor;
-- DELETE dbo.NotificationLog WHERE IsRead=0 AND CreatedAt>=CONVERT(date,GETDATE());
-- EXEC dbo.usp_NotifyLowBalance_SetBased;
-- SET STATISTICS TIME OFF;
GO
