# Set 2 – Join and Subquery Selection Note
**Project:** Bank Loan Portfolio (`BankLoanDB` / `BankLoanMongoDB`)

## 1. Join selection

| Q# | Business question | Join | Reason |
|---|---|---|---|
| 1 | Loans with customer names | INNER JOIN | Every loan belongs to a customer. |
| 2 | Loans with branch details | INNER JOIN | Every loan is issued by a branch. |
| 3 | Overdue loans with borrower and branch | Two INNER JOINs | Only matching loan, customer and branch records are needed. |
| 4 | Customers with loans in multiple branches | INNER JOIN + GROUP BY | Counts distinct branch IDs per customer. |
| 5 | Guarantors who are also borrowers | Multiple INNER JOINs | Links guarantor to their customer record and own loan. |
| 6 | Branches without loans | LEFT JOIN + IS NULL | Retains branches with no matching loan. |
| 7 | Loans and repayment history | LEFT JOIN | Loans with no repayment remain in the result. |
| 8 | Total loan amount per customer | INNER JOIN + GROUP BY | Aggregates loan values by borrower. |
| 9 | Loans without repayment records | LEFT JOIN + IS NULL | Finds loans with no matching repayment. |
| 10 | Borrowers and optional guarantors | INNER + LEFT JOINs | A loan has a borrower; guarantor assignment is optional. |

## 2. Subquery concepts
- `EXISTS` and `NOT EXISTS` test whether related rows are present or absent.
- A scalar subquery compares a loan amount with the bank-wide average.
- A correlated subquery compares each loan with the average for its own branch.
- `ANY` compares with at least one value; `ALL` compares with every value.
- The grouped subquery calculates each customer's total exposure before finding the overall average.

## 3. JOIN vs subquery
The `EXISTS` query can be rewritten with `INNER JOIN` and `DISTINCT`. Prefer `EXISTS` when the question only asks whether a related record exists.

## 4. MongoDB `$lookup`
The scripts use separate collections for customers, branches, loans and repayments. `$lookup` joins referenced documents at query time. Repayments can grow without bound, so keeping them in their own collection is preferable to embedding an ever-growing repayment array in each loan.
