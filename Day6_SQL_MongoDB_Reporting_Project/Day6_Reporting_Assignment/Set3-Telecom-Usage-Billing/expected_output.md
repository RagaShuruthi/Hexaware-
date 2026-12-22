# Expected Output – Set 3: Telecom Usage and Billing Reporting

The overdue and due-status reports use 14-Oct-2026 as the fixed reference date.

## 1. SQL report results

**Q1 – Total call minutes per plan**

| Plan | Call minutes |
|---|---:|
| Starter 299 | 180 |
| Plus 499 | 350 |
| Max 799 | 450 |

**Q2 – Subscribers exceeding their data limit**

| Subscriber | Used data | Plan limit |
|---|---:|---:|
| Aditi Nair | 7.00 GB | 6.00 GB |
| Arjun Pillai | 13.00 GB | 12.00 GB |

**Q3 – Month-wise invoice revenue:** 2026-08 = 299.00; 2026-09 = 2196.00.

**Q4 – Unpaid invoices overdue by more than 15 days:** BILL-202609-6101 (subscriber 101, 34 days, Overdue) and BILL-202609-6104 (subscriber 104, 24 days, Overdue).

**Q5 – Subscribers with no usage:** Neel Roy (105, Mumbai).

**Q6 – ARPU by circle**

| Circle | ARPU |
|---|---:|
| Bengaluru | 674.00 |
| Chennai | 424.00 |
| Mumbai | 299.00 |

**Q7 – Plan popularity:** Starter 299 = 2 subscribers; Plus 499 = 2; Max 799 = 1.

**Q8 – Top data consumers:** Mira Shah = 28.00 GB; Arjun Pillai = 13.00 GB; Aditi Nair = 7.00 GB; Rohan Das = 7.00 GB; Neel Roy = 0.00 GB. (Aditi and Rohan are tied at 7 GB.)

## 2. String and date functions

The invoice-formatting query uses `CONCAT`, `RIGHT` and `CAST` to build a readable invoice number. `UPPER` changes the payment status to uppercase, `FORMAT` displays the due date, and `DATEDIFF` calculates the number of days from the due date. `CASE` labels the current due-date status.

**Due-status query examples:** invoice 6101 = BILL-6101, UNPAID, 10-Sep-2026, 34 days, Payment late; invoice 6102 = BILL-6102, PAID, 15-Sep-2026, Completed; invoice 6104 = BILL-6104, UNPAID, 20-Sep-2026, 24 days, Payment late.

## 3. NULL effect on SUM and AVG

The `LEFT JOIN` produces 6 joined rows: five usage rows and one row for Neel Roy with NULL usage.

- `COUNT(*)` = 6 joined rows.
- `COUNT(call_minutes)` = 5 rows with a usage value.
- `SUM(call_minutes)` = 980; SUM ignores NULL.
- `AVG(call_minutes)` = 196.00 (980 / 5), because AVG ignores NULL.
- `AVG(ISNULL(call_minutes,0))` = 163.33 (980 / 6), because the missing usage is treated as zero.

## 4. MongoDB pipeline results

- Hourly usage: 2026-09-08 09:00 = 360 MB (2 events); 2026-09-08 10:00 = 1130 MB (3 events).
- Average session length: (150 + 270 + 480 + 210 + 330) / 5 = 288 seconds.
- Busiest cell tower: CHN-T01 = 4 events and 840 MB.
