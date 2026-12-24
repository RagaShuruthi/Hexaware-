/*
  Project: SkyBridge Seat Control
  Scenario: Reserve a flight seat once, even when two sessions compete.
  Concepts: transaction, TRY...CATCH, THROW, locking hints and SERIALIZABLE.
*/
USE master;
GO
IF DB_ID(N'SkyBridgeOps') IS NOT NULL
BEGIN
    ALTER DATABASE SkyBridgeOps SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE SkyBridgeOps;
END;
GO
CREATE DATABASE SkyBridgeOps;
GO
USE SkyBridgeOps;
GO

CREATE TABLE dbo.FlightSeat
(
    FlightID INT NOT NULL,
    SeatCode VARCHAR(5) NOT NULL,
    CabinClass VARCHAR(12) NOT NULL,
    SeatStatus VARCHAR(12) NOT NULL CHECK (SeatStatus IN ('OPEN','RESERVED')),
    CONSTRAINT PK_FlightSeat PRIMARY KEY (FlightID, SeatCode)
);

CREATE TABLE dbo.Traveler
(
    TravelerID INT PRIMARY KEY,
    TravelerName NVARCHAR(60) NOT NULL
);

CREATE TABLE dbo.SeatBooking
(
    BookingID INT IDENTITY(1,1) PRIMARY KEY,
    FlightID INT NOT NULL,
    SeatCode VARCHAR(5) NOT NULL,
    TravelerID INT NOT NULL REFERENCES dbo.Traveler(TravelerID),
    FareAmount DECIMAL(10,2) NOT NULL CHECK (FareAmount > 0),
    BookedAt DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT FK_SeatBooking_Seat FOREIGN KEY (FlightID, SeatCode)
        REFERENCES dbo.FlightSeat(FlightID, SeatCode),
    CONSTRAINT UQ_SeatBooking_FlightSeat UNIQUE (FlightID, SeatCode)
);
GO

INSERT INTO dbo.FlightSeat VALUES
(720, '12A', 'ECONOMY', 'OPEN'),
(720, '12B', 'ECONOMY', 'OPEN'),
(720, '2C', 'BUSINESS', 'OPEN');
INSERT INTO dbo.Traveler VALUES
(501, 'Nila Kumar'), (502, 'Dev Menon'), (503, 'Asha Iyer');
GO

/* Reservation uses UPDLOCK + HOLDLOCK so a competing request cannot reserve
   the same available seat while this transaction is checking and changing it. */
DECLARE @FlightID INT = 720,
        @SeatCode VARCHAR(5) = '12A',
        @TravelerID INT = 501,
        @Fare DECIMAL(10,2) = 6400.00;

BEGIN TRY
    SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    BEGIN TRANSACTION;

    IF NOT EXISTS
       (SELECT 1 FROM dbo.FlightSeat WITH (UPDLOCK, HOLDLOCK)
        WHERE FlightID = @FlightID AND SeatCode = @SeatCode
          AND SeatStatus = 'OPEN')
        THROW 52001, 'Seat is not available.', 1;

    INSERT INTO dbo.SeatBooking(FlightID, SeatCode, TravelerID, FareAmount)
    VALUES (@FlightID, @SeatCode, @TravelerID, @Fare);

    UPDATE dbo.FlightSeat
       SET SeatStatus = 'RESERVED'
     WHERE FlightID = @FlightID AND SeatCode = @SeatCode
       AND SeatStatus = 'OPEN';

    IF @@ROWCOUNT <> 1
        THROW 52002, 'Seat status update failed.', 1;

    COMMIT TRANSACTION;
    PRINT 'Seat reservation confirmed.';
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    PRINT CONCAT('Booking rejected: ', ERROR_MESSAGE());
END CATCH;
GO

SELECT s.FlightID, s.SeatCode, s.SeatStatus,
       b.BookingID, t.TravelerName, b.FareAmount
FROM dbo.FlightSeat AS s
LEFT JOIN dbo.SeatBooking AS b
  ON b.FlightID = s.FlightID AND b.SeatCode = s.SeatCode
LEFT JOIN dbo.Traveler AS t ON t.TravelerID = b.TravelerID
ORDER BY s.FlightID, s.SeatCode;
GO

/*
  TWO-SESSION CONCURRENCY TEST (use a fresh OPEN seat such as 12B):
  Session A: set @TravelerID=502, @SeatCode='12B'; add WAITFOR DELAY
             '00:00:08' immediately after BEGIN TRANSACTION.
  Session B: run the same transaction for @TravelerID=503 and @SeatCode='12B'
             while A is waiting.
  Expected: one transaction reserves 12B; the other waits and then receives
            "Seat is not available." The UNIQUE constraint is a final safeguard.

  READ COMMITTED comparison:
  Run the same check-then-insert logic under READ COMMITTED without UPDLOCK/
  HOLDLOCK in two sessions. Both sessions may initially read OPEN; the unique
  constraint prevents duplicate committed bookings, but one session may fail
  at insert/update. Do not remove the unique constraint in a real system.

  SERIALIZABLE holds the relevant key/range locks until transaction completion,
  so the second session's availability check waits and then observes RESERVED.
*/
