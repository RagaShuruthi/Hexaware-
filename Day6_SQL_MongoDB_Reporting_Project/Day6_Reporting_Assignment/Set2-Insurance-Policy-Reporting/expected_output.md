# Expected Output – Set 2: Insurance Policy Reporting

The SQL queries use 10-Oct-2026 as the reference date for expiry and policy-age calculations.

## 1. SQL report results

**Q1 – Policies expiring in the next 30 days:** Policy 501 (XXXX-XXXX-7318, Motor, 28-Oct-2026) and policy 503 (XXXX-XXXX-9052, Life, 05-Nov-2026).

**Q2 – Premium collected per product**

| Product | Premium |
|---|---:|
| Health | 41000.00 |
| Life | 35000.00 |
| Motor | 30000.00 |

**Q3 – Customers with more than one active policy:** Anil Menon – 2; Riya Kapoor – 2.

**Q4 – Claim ratio per product**

| Product | Premium | Claims | Claim ratio |
|---|---:|---:|---:|
| Motor | 30000.00 | 6500.00 | 21.67% |
| Health | 41000.00 | 12500.00 | 30.49% |
| Life | 35000.00 | 0.00 | 0.00% |

**Q5 – Policies without claims:** 503 (XXXX-XXXX-9052, Life), 505 (XXXX-XXXX-4429, Motor), 506 (XXXX-XXXX-6180, Life).

**Q6 – Average premium by age band**

| Age band | Average premium |
|---|---:|
| Below 30 | No rows |
| 30 to 50 | 20125.00 |
| Above 50 | 12750.00 |

Note: Anil Menon and Riya Kapoor are both in the 30 to 50 band. The average of their four premiums is (13500 + 19500 + 26000 + 21500) / 4 = 20125.00. Devika Rao is above 50.

**Q7 – Monthly new policies:** 2024-04 = 1; 2025-11 = 1; 2025-12 = 1; 2026-06 = 1; 2026-08 = 1; 2026-09 = 1.

**Q8 – Top agents by premium:** Joel Mathew 26000; Mohan Iyer 22500; Sana Ali 21500; Farah Khan 19500; Vivek Nair 16500.

## 2. WHERE and HAVING

In Q3, `WHERE policy_status='Active'` removes expired policy rows before grouping. `GROUP BY` then counts active policies for each customer. `HAVING COUNT(*)>1` filters the grouped customer results and keeps only customers with more than one active policy. `WHERE` filters rows; `HAVING` filters groups.

The policy age query uses `DATEDIFF` and `CASE` to label policies. `DATEADD` calculates a review date, and `CONCAT` with `RIGHT` masks the policy number.

**Policy-age query expected bands:** policy 501 = Mid-term; 502 = Mid-term; 503 = Mid-term; 504 = New; 505 = New; 506 = Older policy. The masked values end in 7318, 2841, 9052, 1637, 4429 and 6180 respectively.

## 3. MongoDB pipeline results

The `claim_notes` collection contains five example claim records.

- Claims by status: Approved = 3; Review = 1; Rejected = 1.
- Average settlement time: (4 + 6 + 3) / 3 = 4.33 days.
- Top damage types: Hospital = 2; Body Work = 1; Vehicle Glass = 1. (Water Leak also has one claim; the alphabetical tie-break means Body Work and Vehicle Glass are returned before Water Leak.)
