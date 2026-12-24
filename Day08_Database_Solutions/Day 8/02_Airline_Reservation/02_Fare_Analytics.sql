USE SkyBridgeOps;
GO

/* Add extra bookings to make tied fares visible in the ranking output. */
INSERT INTO dbo.SeatBooking(FlightID, SeatCode, TravelerID, FareAmount)
VALUES
(720, '12B', 502, 6400.00),
(720, '2C', 503, 11900.00);
UPDATE dbo.FlightSeat SET SeatStatus = 'RESERVED'
WHERE FlightID = 720 AND SeatCode IN ('12B','2C');
GO

/* RANK leaves gaps after ties; DENSE_RANK does not. */
SELECT FlightID, TravelerID, FareAmount,
       RANK() OVER (PARTITION BY FlightID ORDER BY FareAmount DESC) AS FareRank,
       DENSE_RANK() OVER (PARTITION BY FlightID ORDER BY FareAmount DESC) AS DenseFareRank
FROM dbo.SeatBooking
ORDER BY FlightID, FareAmount DESC, TravelerID;
GO

/* CTE report plus cumulative revenue for each flight. */
;WITH FareRows AS
(
    SELECT BookingID, FlightID, TravelerID, FareAmount, BookedAt,
           RANK() OVER (PARTITION BY FlightID ORDER BY FareAmount DESC) AS FareRank,
           DENSE_RANK() OVER (PARTITION BY FlightID ORDER BY FareAmount DESC) AS DenseFareRank
    FROM dbo.SeatBooking
),
RevenueRows AS
(
    SELECT *,
           SUM(FareAmount) OVER
             (PARTITION BY FlightID ORDER BY BookedAt, BookingID
              ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningFlightRevenue
    FROM FareRows
)
SELECT FlightID, BookingID, TravelerID, FareAmount, FareRank,
       DenseFareRank, RunningFlightRevenue
FROM RevenueRows
ORDER BY FlightID, BookedAt, BookingID;
GO

/*
  Example with fares 11900, 6400, 6400:
  RANK()       -> 1, 2, 2
  DENSE_RANK() -> 1, 2, 2
  With a further fare of 5200:
  RANK()       -> 1, 2, 2, 4
  DENSE_RANK() -> 1, 2, 2, 3
*/
