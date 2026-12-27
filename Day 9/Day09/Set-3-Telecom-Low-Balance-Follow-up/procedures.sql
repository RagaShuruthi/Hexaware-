USE Day9TelecomDB;
GO
CREATE OR ALTER PROCEDURE dbo.usp_Recharge
    @SubscriberID INT,
    @PlanID INT,
    @Amount DECIMAL(12,2),
    @NewBalance DECIMAL(12,2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET @NewBalance=NULL;

    BEGIN TRY
        IF @Amount<=0 THROW 50201,'Recharge amount must be greater than zero.',1;
        BEGIN TRANSACTION;

        DECLARE @CurrentBalance DECIMAL(12,2),@PlanAmount DECIMAL(12,2),
                @ValidityDays INT,@PlanActive BIT,@SubscriberType VARCHAR(10);

        SELECT @CurrentBalance=Balance,@SubscriberType=SubscriberType
        FROM dbo.Subscribers WITH (UPDLOCK,HOLDLOCK)
        WHERE SubscriberID=@SubscriberID;

        IF @CurrentBalance IS NULL THROW 50202,'Subscriber does not exist.',1;
        IF @SubscriberType<>'Prepaid' THROW 50203,'Recharge is allowed only for prepaid subscribers.',1;

        SELECT @PlanAmount=Amount,@ValidityDays=ValidityDays,@PlanActive=IsActive
        FROM dbo.RechargePlans
        WHERE PlanID=@PlanID;

        IF @PlanAmount IS NULL OR @PlanActive=0
            THROW 50204,'Recharge plan is invalid or inactive.',1;

        -- Require the entered amount to match the selected plan amount.
        IF @Amount<>@PlanAmount
            THROW 50205,'Recharge amount does not match the selected plan.',1;

        SET @NewBalance=@CurrentBalance+@Amount;

        UPDATE dbo.Subscribers
        SET Balance=@NewBalance,PlanID=@PlanID,
            ValidUntil=DATEADD(DAY,@ValidityDays,CONVERT(date,GETDATE())),
            Status='Active'
        WHERE SubscriberID=@SubscriberID;

        INSERT dbo.RechargeHistory(SubscriberID,PlanID,Amount,NewBalance)
        VALUES (@SubscriberID,@PlanID,@Amount,@NewBalance);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
        SET @NewBalance=NULL;
        THROW;
    END CATCH
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_ValidityDaysLeft
(
    @ValidUntil DATE
)
RETURNS INT
AS
BEGIN
    RETURN CASE WHEN @ValidUntil IS NULL THEN NULL
                WHEN DATEDIFF(DAY,CONVERT(date,GETDATE()),@ValidUntil)<0 THEN 0
                ELSE DATEDIFF(DAY,CONVERT(date,GETDATE()),@ValidUntil) END;
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_LastFiveRecharges
(
    @SubscriberID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP (5) RechargeID,SubscriberID,PlanID,Amount,RechargeDate,NewBalance
    FROM dbo.RechargeHistory
    WHERE SubscriberID=@SubscriberID
    ORDER BY RechargeDate DESC,RechargeID DESC
);
GO
-- Demo:
-- DECLARE @Balance DECIMAL(12,2);
-- EXEC dbo.usp_Recharge @SubscriberID=1,@PlanID=1,@Amount=199,@NewBalance=@Balance OUTPUT;
-- SELECT @Balance AS NewBalance;
-- SELECT dbo.fn_ValidityDaysLeft( DATEADD(DAY,10,CONVERT(date,GETDATE())) ) AS DaysLeft;
-- SELECT * FROM dbo.fn_LastFiveRecharges(1);
GO
