# Set 3 – Join and Subquery Selection Note
**Project:** Retail Returns and Refunds (`RetailReturnsDB` / `RetailReturnsMongoDB`)

## 1. Join selection

| Q# | Business question | Join | Reason |
|---|---|---|---|
| 1 | Returns with customer names | INNER JOIN | Each return belongs to a customer. |
| 2 | Returns with product details | INNER JOIN | Each return refers to a product. |
| 3 | Product return rate above 10% | INNER + LEFT JOIN on aggregates | Aggregating sales and returns separately prevents row multiplication. |
| 4 | Returns without refunds | INNER + LEFT JOIN | A return must exist; refund is optional. |
| 5 | Store with highest refund total | INNER JOIN + subquery | Compares each store total with the maximum total. |
| 6 | Employees and managers | SELF JOIN / LEFT JOIN | Both roles are represented in Employees. |
| 7 | Returns with optional refunds | LEFT JOIN | Keeps returns that have not been refunded. |
| 8 | All customers and returns | LEFT JOIN | Keeps customers who have never returned an item. |
| 9 | Products without returns | LEFT JOIN + IS NULL | Identifies products with no matching return. |
| 10 | All stores and refund totals | LEFT JOIN + GROUP BY | Keeps stores with zero refunds. |

## 2. NULL and subquery concepts
`NOT IN` can produce no rows if its subquery includes `NULL`, because comparisons with NULL are UNKNOWN. Filtering NULLs from the subquery or using `NOT EXISTS` avoids this issue. `ANY` means at least one comparison succeeds. The product refund query uses a derived table to calculate average product refund totals.

## 3. JOIN vs subquery
Customers who submitted feedback can be found with `IN` or with `INNER JOIN` plus `DISTINCT`. Customers without feedback are more safely found with `NOT EXISTS`.

## 4. SQL Server JOINs vs MongoDB `$lookup`
SQL JOINs return tabular rows. MongoDB `$lookup` places matched documents in an array. `$unwind` turns array elements into individual pipeline documents. Small, bounded feedback details may be embedded with a return, while customers, products and stores are shared master records and are commonly kept separately.
