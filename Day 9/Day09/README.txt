DAY 9 - VIEWS, STORED PROCEDURES, FUNCTIONS AND CURSORS
SQL SERVER 2025 AND MONGODB 8.0

This package contains complete example solutions for all three scenarios in
the Day 9 assignment PDF:

1. Set-1-Retail-Order-Fulfilment
2. Set-2-Insurance-Premium-Processing
3. Set-3-Telecom-Low-Balance-Follow-up

Each scenario folder contains:
- setup.sql: creates a sample database, tables, constraints and test rows.
- views.sql: creates the required SQL Server views.
- procedures.sql: creates stored procedures and user-defined functions.
- cursor.sql: creates the cursor procedure and its set-based alternative.
- mongo_view.js: sample MongoDB collection data and db.createView() definition.
- comparison_note.txt: explains cursor versus set-based processing.

RUN ORDER
1. Open SQL Server Management Studio (SSMS).
2. Run setup.sql for one scenario.
3. Run views.sql, procedures.sql and cursor.sql in that same scenario folder.
4. Run the MongoDB script in mongosh or MongoDB Compass with mongosh support.
5. Uncomment and run the demonstration calls at the bottom of procedures.sql
   where needed.

IMPORTANT NOTES
- These are self-contained learning examples with sample schemas and sample data.
- Run each scenario in its own database; the scripts create:
  Day9RetailDB, Day9InsuranceDB and Day9TelecomDB.
- SQL Server and MongoDB are separate systems. The MongoDB scripts create
  example collections independently; they do not connect to SQL Server.
- Run either the cursor or set-based procedure for a scenario when comparing
  results. Restore/reset data before a fair timing comparison.
- The assignment does not prescribe a detailed source schema, tax rate,
  discount schedule, or recharge-plan policy. The scripts make these assumptions
  explicit in comments and keep the examples internally consistent.

No external repository is included in this submission package.
