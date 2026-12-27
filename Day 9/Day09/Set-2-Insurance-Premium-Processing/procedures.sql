USE Day9InsuranceDB;
GO
CREATE OR ALTER PROCEDURE dbo.usp_RenewPolicy
    @PolicyID INT,
    @NewPremium DECIMAL(12,2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET @NewPremium=NULL;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @OldPremium DECIMAL(12,2), @NoClaimYears INT, @Status VARCHAR(20);
        SELECT @OldPremium=Premium,@NoClaimYears=NoClaimYears,@Status=Status
        FROM dbo.Policies WITH (UPDLOCK,HOLDLOCK)
        WHERE PolicyID=@PolicyID;

        IF @OldPremium IS NULL THROW 50101,'Policy does not exist.',1;
        IF @Status <> 'Active' THROW 50102,'Only active policies can be renewed.',1;
        IF EXISTS
        (
            SELECT 1 FROM dbo.Claims
            WHERE PolicyID=@PolicyID AND ClaimStatus='Pending'
        )
            THROW 50103,'Policy has a pending claim and cannot be renewed.',1;

        -- Apply the same discount rule as the scalar function.
        SET @NewPremium = CONVERT(DECIMAL(12,2),
            @OldPremium * (1 - CASE WHEN @NoClaimYears>=3 THEN 0.15
                                    WHEN @NoClaimYears>=1 THEN 0.05
                                    ELSE 0 END));

        UPDATE dbo.Policies
        SET Premium=@NewPremium,
            RenewalDate=DATEADD(YEAR,1,RenewalDate)
        WHERE PolicyID=@PolicyID;

        INSERT dbo.PolicyAudit(PolicyID,ActionName,OldPremium,NewPremium,Details)
        VALUES (@PolicyID,'Renewal',@OldPremium,@NewPremium,
                'Policy renewed; premium recalculated using no-claim discount.');

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
        SET @NewPremium=NULL;
        THROW;
    END CATCH
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_PremiumWithNoClaimDiscount
(
    @BasePremium DECIMAL(12,2),
    @NoClaimYears INT
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Discount DECIMAL(5,4)=
        CASE WHEN @NoClaimYears>=3 THEN 0.15
             WHEN @NoClaimYears>=1 THEN 0.05
             ELSE 0 END;
    RETURN CONVERT(DECIMAL(12,2),@BasePremium*(1-@Discount));
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_AgentRenewalQuotes
(
    @AgentID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT p.PolicyID,p.CustomerID,c.CustomerName,p.PolicyType,
           p.Premium AS CurrentPremium,p.NoClaimYears,
           dbo.fn_PremiumWithNoClaimDiscount(p.Premium,p.NoClaimYears) AS QuotedPremium,
           p.RenewalDate
    FROM dbo.Policies p
    JOIN dbo.InsuranceCustomers c ON c.CustomerID=p.CustomerID
    WHERE p.AgentID=@AgentID
      AND p.Status='Active'
      AND p.RenewalDate <= DATEADD(DAY,30,CONVERT(date,GETDATE()))
);
GO
-- Demo:
-- DECLARE @Premium DECIMAL(12,2);
-- EXEC dbo.usp_RenewPolicy @PolicyID=1002,@NewPremium=@Premium OUTPUT;
-- SELECT @Premium AS RenewedPremium;
-- SELECT dbo.fn_PremiumWithNoClaimDiscount(10000,3) AS DiscountedPremium;
-- SELECT * FROM dbo.fn_AgentRenewalQuotes(1);
GO
