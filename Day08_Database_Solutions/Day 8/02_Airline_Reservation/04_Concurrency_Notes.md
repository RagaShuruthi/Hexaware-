# Concurrency observation – SkyBridge Seat Control

## Test setup

Use two SSMS windows connected to `SkyBridgeOps`. Ensure seat `12B` is OPEN before starting. Run the reservation transaction from `01_Airline_Reservation.sql` in both windows, using different traveler IDs and the same flight/seat.

To make the overlap visible, insert this line after `BEGIN TRANSACTION` in Session A:
```sql
WAITFOR DELAY '00:00:08';
```
Start Session B during the delay.

## READ COMMITTED

READ COMMITTED prevents dirty reads, but a normal availability SELECT does not by itself reserve the seat for the transaction. Two sessions may both read OPEN before either inserts. A unique constraint on `(FlightID, SeatCode)` prevents two committed bookings, but the losing session may receive a duplicate-key error.

## SERIALIZABLE

SERIALIZABLE holds key/range locks to prevent another transaction from inserting or changing rows in the protected range until the transaction ends. In this example, `UPDLOCK, HOLDLOCK` on the seat lookup makes the second request wait; after the first commits, the second request observes that the seat is no longer OPEN.

## Why keep the unique constraint?

Application checks are not a substitute for a database constraint. The unique key is a final integrity guarantee that a flight seat cannot be booked twice.
