# Isolation-level observation – ClearRoute Bank

## READ COMMITTED

READ COMMITTED prevents a transaction from reading data that another transaction has not committed. Under the traditional lock-based implementation, shared locks are released as the statement progresses/finishes. A later statement in the same transaction can see a newer committed value (a non-repeatable read is possible).

**Two-session exercise**

1. In SSMS window A:
   ```sql
   USE ClearRouteBank;
   SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
   BEGIN TRAN;
   SELECT AvailableBalance FROM dbo.CustomerAccount WHERE AccountID = 41001;
   WAITFOR DELAY '00:00:10';
   SELECT AvailableBalance FROM dbo.CustomerAccount WHERE AccountID = 41001;
   COMMIT;
   ```
2. During the wait, in SSMS window B:
   ```sql
   USE ClearRouteBank;
   BEGIN TRAN;
   UPDATE dbo.CustomerAccount
   SET AvailableBalance = AvailableBalance - 100
   WHERE AccountID = 41001;
   COMMIT;
   ```
3. If B commits before A's second SELECT, A can see the new committed balance on its second read.

## SNAPSHOT

SNAPSHOT gives a transaction a consistent version of committed data as of the start of that transaction. It uses row versions rather than holding shared locks for ordinary reads.

Enable it once (run outside an active transaction):
```sql
USE master;
ALTER DATABASE ClearRouteBank SET ALLOW_SNAPSHOT_ISOLATION ON;
```

Repeat Session A using:
```sql
USE ClearRouteBank;
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
BEGIN TRAN;
SELECT AvailableBalance FROM dbo.CustomerAccount WHERE AccountID = 41001;
WAITFOR DELAY '00:00:10';
SELECT AvailableBalance FROM dbo.CustomerAccount WHERE AccountID = 41001;
COMMIT;
```
Run Session B's update during the delay. Session A's two reads see the same transaction-start version.

## Summary and cost

- READ COMMITTED: avoids dirty reads; separate statements may see different committed values.
- SNAPSHOT: consistent transaction-level reads; SQL Server must maintain row versions, which consumes version-store space and adds versioning work.
- SNAPSHOT does not mean writes are conflict-free. Concurrent updates can still cause update conflicts that the application must handle.
- The exact locking/versioning behaviour depends on database options, including READ_COMMITTED_SNAPSHOT. This exercise explicitly selects the isolation level to make the comparison clear.
