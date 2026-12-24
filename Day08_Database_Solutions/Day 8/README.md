# Day 08 – Database Operations Project

**Project:** Transaction-Safe Business Operations and Analytical Reporting  
**Platforms:** Microsoft SQL Server and MongoDB  
**Purpose:** Independent implementation of the three business scenarios using the Day-08 topics.

## Project structure

- `01_Funds_Transfer/01_Funds_Transfer.sql` – schema, seed data, successful transfer, forced rollback, savepoint example and CTE statement.
- `01_Funds_Transfer/02_Isolation_Notes.md` – READ COMMITTED and SNAPSHOT session walkthrough.
- `01_Funds_Transfer/03_Funds_Transfer.mongodb.js` – MongoDB multi-document transfer.
- `02_Airline_Reservation/01_Airline_Reservation.sql` – seat reservation transaction and two-session concurrency test.
- `02_Airline_Reservation/02_Fare_Analytics.sql` – RANK, DENSE_RANK, CTE and running revenue.
- `02_Airline_Reservation/03_Airline_Reservation.mongodb.js` – MongoDB transactional seat reservation.
- `03_Retail_Inventory/01_Inventory_Reservation.sql` – stock reservation, order creation and insufficient-stock rollback.
- `03_Retail_Inventory/02_Inventory_Analytics.sql` – correlated subquery, category ranking and month-on-month sales.
- `03_Retail_Inventory/03_Inventory_Operations.mongodb.js` – atomic stock update and multi-document order transaction.

## How to run

1. Open SQL Server Management Studio and connect to your Database Engine.
2. Run each SQL file in its own query window, in the numbered order shown above. The SQL scripts create their own databases.
3. Review the `SELECT` statements after each transaction. The scripts intentionally include a failure test; the `TRY...CATCH` block should handle it and show unchanged balances/stock.
4. Open MongoDB Compass or `mongosh`, select the JavaScript file contents and run them in a test MongoDB deployment that supports transactions (a replica set or sharded cluster).
5. For MongoDB transaction examples, configure the connection to a replica set. Standalone MongoDB servers do not support multi-document transactions.

## Notes

- These are runnable learning examples with fictional records and amounts.
- Run in a development/test environment, not against production data.
- SQL Server and MongoDB scripts are separate implementations; run them in their respective tools.
- SQL Server transaction concurrency demonstrations require two separate SSMS query windows connected to the same database.
