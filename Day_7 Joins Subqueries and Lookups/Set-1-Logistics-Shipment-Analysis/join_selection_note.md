# Set 1 – Join and Subquery Selection Note
**Project:** Logistics Shipment Analysis (`LogisticsDB` / `LogisticsMongoDB`)

## 1. Join selection

| Q# | Business question | Join | Reason |
|---|---|---|---|
| 1 | Shipments with customer names | INNER JOIN | Only matching shipment/customer records are needed. |
| 2 | Shipments with carrier details | INNER JOIN | Every shipment has a carrier. |
| 3 | Delayed shipments with carrier details | INNER JOIN | Carrier details are required for each delayed shipment. |
| 4 | Source and destination hubs | Two INNER JOINs | Hubs is joined twice using different aliases. |
| 5 | Hubs with no outbound shipments | LEFT JOIN + IS NULL | Retains every hub, then selects unmatched hubs. |
| 6 | All customers and shipments | LEFT JOIN | Customers without shipments remain visible. |
| 7 | Shipments and tracking events | LEFT JOIN | Pending shipments remain visible even without events. |
| 8 | Employees and supervisors | SELF JOIN | Employee and supervisor are rows in the same table. |
| 9 | Shipments without tracking events | LEFT JOIN + IS NULL | Finds shipments with no matching event. |
| 10 | All hubs and outbound shipments | FULL OUTER JOIN | Preserves unmatched rows from both sides. |

## 2. Subquery concepts
- `IN` checks whether a customer belongs to a set returned by a subquery.
- `EXISTS` checks whether at least one related shipment exists.
- `ANY` means the comparison must be true for at least one returned value.
- `ALL` means the comparison must be true for every returned value.
- The correlated destination-count query refers to the current customer row.
- The nested `MAX` query finds the second-highest shipping cost per destination hub.

## 3. JOIN vs subquery
The customer `IN` query can be rewritten using `INNER JOIN` plus `DISTINCT`. `EXISTS` is useful when only existence matters and avoids duplicate customer rows.

## 4. MongoDB `$lookup`
`$lookup` adds matching documents as an array and behaves like a left outer join. `$unwind` can be used when one output row per matched document is required. Embedding small, bounded event arrays can be convenient, while customer and carrier master data is better kept separately when shared by many shipments.
