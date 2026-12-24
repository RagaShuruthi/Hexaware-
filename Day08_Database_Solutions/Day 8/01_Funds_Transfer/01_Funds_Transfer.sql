/*
  Project: ClearRoute Banking Operations
  Scenario: Move funds between two customer accounts safely.
  Concepts: BEGIN TRAN, COMMIT, ROLLBACK, TRY...CATCH, THROW,
            SAVE TRANSACTION, CTE, ROW_NUMBER and LAG.
*/
USE master;
GO
IF DB_ID(N'ClearRouteBank') IS NOT NULL
BEGIN
    ALTER DATABASE ClearRouteBank SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ClearRouteBank;
END;
GO
CREATE DATABASE ClearRouteBank;
GO
USE ClearRouteBank;
GO

CREATE TABLE dbo.CustomerAccount
(
    AccountID       INT PRIMARY KEY,
    AccountHolder   NVARCHAR(60) NOT NULL,
    AvailableBalance DECIMAL(12,2) NOT NULL CHECK (AvailableBalance >= 0),
    AccountStatus   VARCHAR(12) NOT NULL CHECK (AccountStatus IN ('ACTIVE','BLOCKED'))
);
GO

CREATE TABLE dbo.AccountActivity
(
    ActivityID      INT IDENTITY(1,1) PRIMARY KEY,
    TransferRef     VARCHAR(20) NOT NULL,
    AccountID       INT NOT NULL REFERENCES dbo.CustomerAccount(AccountID),
    ActivityType    VARCHAR(20) NOT NULL,
    SignedAmount    DECIMAL(12,2) NOT NULL,
    ActivityDate    DATETIME2(0) NOT NULL DEFAULT SYSDATETIME()
);
GO

INSERT INTO dbo.CustomerAccount(AccountID, AccountHolder, AvailableBalance, AccountStatus)
VALUES
(41001, 'Mira Shah', 25000.00, 'ACTIVE'),
(41002, 'Arun Das', 12000.00, 'ACTIVE'),
(41003, 'Leena Roy', 8000.00, 'BLOCKED');
GO

/* 1. Successful transfer with pre-debit validation. */
DECLARE @FromAccount INT = 41001,
        @ToAccount INT = 41002,
        @TransferAmount DECIMAL(12,2) = 3500.00,
        @TransferRef VARCHAR(20) = 'CR-TR-1001';

BEGIN TRY
    BEGIN TRANSACTION;

    IF @TransferAmount <= 0
        THROW 51001, 'Transfer amount must be greater than zero.', 1;

    IF NOT EXISTS
       (SELECT 1 FROM dbo.CustomerAccount WITH (UPDLOCK, HOLDLOCK)
        WHERE AccountID = @FromAccount AND AccountStatus = 'ACTIVE')
        THROW 51002, 'Debit account is missing or not active.', 1;

    IF NOT EXISTS
       (SELECT 1 FROM dbo.CustomerAccount WITH (UPDLOCK, HOLDLOCK)
        WHERE AccountID = @ToAccount AND AccountStatus = 'ACTIVE')
        THROW 51003, 'Credit account is missing or not active.', 1;

    IF (SELECT AvailableBalance FROM dbo.CustomerAccount
        WHERE AccountID = @FromAccount) < @TransferAmount
        THROW 51004, 'Insufficient funds.', 1;

    UPDATE dbo.CustomerAccount
       SET AvailableBalance = AvailableBalance - @TransferAmount
     WHERE AccountID = @FromAccount;

    UPDATE dbo.CustomerAccount
       SET AvailableBalance = AvailableBalance + @TransferAmount
     WHERE AccountID = @ToAccount;

    INSERT INTO dbo.AccountActivity(TransferRef, AccountID, ActivityType, SignedAmount)
    VALUES (@TransferRef, @FromAccount, 'TRANSFER_OUT', -@TransferAmount),
           (@TransferRef, @ToAccount, 'TRANSFER_IN', @TransferAmount);

    COMMIT TRANSACTION;
    PRINT 'Transfer completed.';
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    PRINT CONCAT('Transfer failed: ', ERROR_MESSAGE());
    THROW;
END CATCH;
GO

SELECT AccountID, AccountHolder, AvailableBalance, AccountStatus
FROM dbo.CustomerAccount ORDER BY AccountID;
GO

/* 2. Deliberate failure after debit: both account balances must remain unchanged. */
DECLARE @BeforeDebit DECIMAL(12,2),
        @BeforeCredit DECIMAL(12,2),
        @TestAmount DECIMAL(12,2) = 1000.00;

SELECT @BeforeDebit = AvailableBalance FROM dbo.CustomerAccount WHERE AccountID = 41001;
SELECT @BeforeCredit = AvailableBalance FROM dbo.CustomerAccount WHERE AccountID = 41002;

BEGIN TRY
    BEGIN TRANSACTION;

    UPDATE dbo.CustomerAccount
       SET AvailableBalance = AvailableBalance - @TestAmount
     WHERE AccountID = 41001;

    -- Deliberate application failure after the debit.
    THROW 51010, 'Demonstration failure after debit.', 1;

    UPDATE dbo.CustomerAccount
       SET AvailableBalance = AvailableBalance + @TestAmount
     WHERE AccountID = 41002;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    PRINT CONCAT('Expected rollback: ', ERROR_MESSAGE());
END CATCH;

SELECT AccountID, AvailableBalance,
       CASE
         WHEN AccountID = 41001 AND AvailableBalance = @BeforeDebit THEN 'UNCHANGED'
         WHEN AccountID = 41002 AND AvailableBalance = @BeforeCredit THEN 'UNCHANGED'
         ELSE 'CHECK REQUIRED'
       END AS RollbackEvidence
FROM dbo.CustomerAccount
WHERE AccountID IN (41001, 41002)
ORDER BY AccountID;
GO

/* 3. SAVEPOINT: retain the transfer, undo only the optional fee posting. */
DECLARE @CoreTransfer DECIMAL(12,2) = 500.00,
        @ServiceFee DECIMAL(12,2) = 25.00;

BEGIN TRY
    BEGIN TRANSACTION;

    UPDATE dbo.CustomerAccount
       SET AvailableBalance = AvailableBalance - @CoreTransfer
     WHERE AccountID = 41001 AND AccountStatus = 'ACTIVE'
       AND AvailableBalance >= @CoreTransfer;
    IF @@ROWCOUNT <> 1 THROW 51020, 'Transfer debit could not be completed.', 1;

    UPDATE dbo.CustomerAccount
       SET AvailableBalance = AvailableBalance + @CoreTransfer
     WHERE AccountID = 41002 AND AccountStatus = 'ACTIVE';
    IF @@ROWCOUNT <> 1 THROW 51021, 'Transfer credit could not be completed.', 1;

    INSERT INTO dbo.AccountActivity(TransferRef, AccountID, ActivityType, SignedAmount)
    VALUES ('CR-TR-1002', 41001, 'TRANSFER_OUT', -@CoreTransfer),
           ('CR-TR-1002', 41002, 'TRANSFER_IN', @CoreTransfer);

    SAVE TRANSACTION BeforeFee;

    -- Optional fee posting is simulated, then intentionally undone.
    UPDATE dbo.CustomerAccount
       SET AvailableBalance = AvailableBalance - @ServiceFee
     WHERE AccountID = 41001;

    INSERT INTO dbo.AccountActivity(TransferRef, AccountID, ActivityType, SignedAmount)
    VALUES ('CR-FEE-1002', 41001, 'SERVICE_FEE', -@ServiceFee);

    ROLLBACK TRANSACTION BeforeFee;
    COMMIT TRANSACTION;
    PRINT 'Transfer retained; fee step rolled back.';
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    PRINT CONCAT('Savepoint demonstration failed: ', ERROR_MESSAGE());
    THROW;
END CATCH;
GO

SELECT * FROM dbo.CustomerAccount ORDER BY AccountID;
SELECT * FROM dbo.AccountActivity ORDER BY ActivityID;
GO

/* 4. Monthly account statement using a CTE, ROW_NUMBER and LAG.
      Running balance is reconstructed from the opening balance plus signed entries. */
DECLARE @StatementMonth DATE = DATEFROMPARTS(YEAR(GETDATE()), MONTH(GETDATE()), 1);

;WITH MonthlyEntries AS
(
    SELECT a.ActivityID, a.TransferRef, a.AccountID, a.ActivityType,
           a.SignedAmount, a.ActivityDate,
           ROW_NUMBER() OVER
             (PARTITION BY a.AccountID ORDER BY a.ActivityDate, a.ActivityID) AS EntryNumber,
           SUM(a.SignedAmount) OVER
             (PARTITION BY a.AccountID ORDER BY a.ActivityDate, a.ActivityID
              ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS NetMovement
    FROM dbo.AccountActivity AS a
    WHERE a.ActivityDate >= @StatementMonth
      AND a.ActivityDate < DATEADD(MONTH, 1, @StatementMonth)
),
StatementRows AS
(
    SELECT m.*,
           ac.AvailableBalance - totals.MonthMovement + m.NetMovement AS StatementBalance
    FROM MonthlyEntries AS m
    INNER JOIN dbo.CustomerAccount AS ac ON ac.AccountID = m.AccountID
    INNER JOIN
    (
        SELECT AccountID, SUM(SignedAmount) AS MonthMovement
        FROM MonthlyEntries GROUP BY AccountID
    ) AS totals ON totals.AccountID = m.AccountID
)
SELECT AccountID, EntryNumber, TransferRef, ActivityType, SignedAmount,
       LAG(StatementBalance, 1) OVER
         (PARTITION BY AccountID ORDER BY ActivityDate, ActivityID) AS PreviousBalance,
       StatementBalance AS CurrentBalance, ActivityDate
FROM StatementRows
ORDER BY AccountID, ActivityDate, ActivityID;
GO
