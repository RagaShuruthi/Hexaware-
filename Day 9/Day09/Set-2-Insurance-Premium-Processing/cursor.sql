USE Day9InsuranceDB;
GO
CREATE OR ALTER PROCEDURE dbo.usp_LapsePolicies_Cursor
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @PolicyID INT,@OldPremium DECIMAL(12,2);

    DECLARE policy_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT PolicyID,Premium
        FROM dbo.Policies
        WHERE Status='Active' AND RenewalDate<CONVERT(date,GETDATE())
          AND NOT EXISTS
              (SELECT 1 FROM dbo.Claims c
               WHERE c.PolicyID=Policies.PolicyID AND c.ClaimStatus='Pending');

    OPEN policy_cursor;
    FETCH NEXT FROM policy_cursor INTO @PolicyID,@OldPremium;
    WHILE @@FETCH_STATUS=0
    BEGIN
        UPDATE dbo.Policies SET Status='Lapsed' WHERE PolicyID=@PolicyID;
        INSERT dbo.PolicyAudit(PolicyID,ActionName,OldPremium,NewPremium,Details)
        VALUES (@PolicyID,'Lapsed',@OldPremium,@OldPremium,'Policy lapsed after renewal date.');
        FETCH NEXT FROM policy_cursor INTO @PolicyID,@OldPremium;
    END
    CLOSE policy_cursor;
    DEALLOCATE policy_cursor;
END;
GO

CREATE OR ALTER PROCEDURE dbo.usp_LapsePolicies_SetBased
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Changed TABLE(PolicyID INT,OldPremium DECIMAL(12,2));

    UPDATE p
    SET Status='Lapsed'
    OUTPUT inserted.PolicyID,deleted.Premium INTO @Changed(PolicyID,OldPremium)
    FROM dbo.Policies p
    WHERE p.Status='Active'
      AND p.RenewalDate<CONVERT(date,GETDATE())
      AND NOT EXISTS
          (SELECT 1 FROM dbo.Claims c
           WHERE c.PolicyID=p.PolicyID AND c.ClaimStatus='Pending');

    INSERT dbo.PolicyAudit(PolicyID,ActionName,OldPremium,NewPremium,Details)
    SELECT PolicyID,'Lapsed',OldPremium,OldPremium,'Policy lapsed after renewal date.'
    FROM @Changed;
END;
GO
-- Run one procedure at a time against equivalent reset data.
GO
