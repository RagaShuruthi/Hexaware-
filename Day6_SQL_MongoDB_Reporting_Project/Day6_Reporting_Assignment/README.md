# Day 6 – SQL Functions, Joins and MongoDB Aggregation

This folder contains three separate beginner-level assignment projects. Each set has the same simple structure:

- `reports.sql` – creates the database, tables, sample records and SQL reports.
- `reports.js` – creates a MongoDB collection, inserts sample documents and runs three aggregation pipelines.
- `expected_output.md` – describes the purpose and expected results of the reports, including the requested SQL concepts.

## Folder structure

```text
Day6_Reporting_Assignment/
|-- README.md
|-- Set1-Retail-Sales-Reporting/
|   |-- reports.sql
|   |-- reports.js
|   `-- expected_output.md
|-- Set2-Insurance-Policy-Reporting/
|   |-- reports.sql
|   |-- reports.js
|   `-- expected_output.md
`-- Set3-Telecom-Usage-Billing/
    |-- reports.sql
    |-- reports.js
    `-- expected_output.md
```

## Software required

- SQL Server and SQL Server Management Studio (SSMS)
- MongoDB Community Server and `mongosh`

## How to run the SQL files

1. Open SSMS and connect to your SQL Server instance.
2. Open the `reports.sql` file for the set you want to run.
3. Execute the complete script from the beginning.
4. Check the Results and Messages tabs. The script creates its own database and sample data before running the reports.
5. Open that set's `expected_output.md` to compare the results.

Run each set's SQL script separately. The database names are different, so the three projects do not share tables. If you run a script again after its database has already been created, remove the old practice database in SSMS first or use a fresh SQL Server instance.

## How to run the MongoDB files

1. Open `mongosh`.
2. Open the `reports.js` file for the required set.
3. Run the file using `load("full-path-to-reports.js")`, replacing the example with the actual file path on your computer.
4. The script selects its own database, recreates its sample collection and prints the three aggregation results.

The MongoDB scripts use `drop()` before inserting the sample records, so each run starts with the sample data included in that file.

## Notes

- The sample records are included directly in the SQL and JavaScript files. No separate dataset download is required.
- Fixed reference dates are used in the insurance and telecom reports so the expected results remain consistent when the files are executed later.
- The expected-output documents are guides for checking the query results. Small display differences, such as decimal formatting, may depend on the SQL/MongoDB client.
