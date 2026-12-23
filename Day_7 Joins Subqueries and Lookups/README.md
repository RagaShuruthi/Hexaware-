# Day 7 – Joins, Subqueries and Lookups

A reference-style practice project containing three independent business scenarios.

## Project structure
- `Set-1-Logistics-Shipment-Analysis`
- `Set-2-Bank-Loan-Portfolio`
- `Set-3-Retail-Returns-and-Refunds`

Each set contains:
- `setup.sql` – creates the SQL Server database, tables and sample records.
- `advanced_reports.sql` – runs JOIN and subquery reports.
- `reports.js` – creates MongoDB collections, inserts sample documents and runs three `$lookup` pipelines.
- `join_selection_note.md` – explains join choices and subquery concepts.

## Requirements
- Microsoft SQL Server and SQL Server Management Studio (SSMS)
- MongoDB Server and MongoDB Shell (`mongosh`)

## Execution order
For each set:
1. Execute `setup.sql` in SSMS.
2. Execute `advanced_reports.sql` in SSMS.
3. Run `reports.js` in `mongosh`.
4. Review `join_selection_note.md`.

## Database names
| Set | SQL Server | MongoDB |
|---|---|---|
| Logistics | `LogisticsDB` | `LogisticsMongoDB` |
| Bank Loan Portfolio | `BankLoanDB` | `BankLoanMongoDB` |
| Retail Returns and Refunds | `RetailReturnsDB` | `RetailReturnsMongoDB` |

## Important
The setup scripts drop and recreate their dedicated practice databases. The MongoDB scripts drop and recreate their project collections. Do not run these scripts against databases containing data you need to keep.

## Reference
Folder and file conventions follow the supplied reference repository:
https://github.com/shakthiiiiii/hexaware/tree/main/Day-7-Joins-Subqueries-Lookups

This is an independently prepared practice copy. Review the scripts and execute them in your own environment before submission.
