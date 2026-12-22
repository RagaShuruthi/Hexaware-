# Expected Output – Set 1: Retail Sales Reporting

Run `reports.sql` in SQL Server Management Studio after selecting the script from the beginning. The fixed reporting date for the pending-order example is 01-Oct-2026.

## 1. SQL report results

**Q1 – Top five products by revenue**

| Product | Revenue |
|---|---:|
| Travel Backpack | 6450.00 |
| Wireless Keyboard | 4100.00 |
| Bluetooth Speaker | 3500.00 |
| Study Table Lamp | 1900.00 |
| Sketch Book Set | 1500.00 |

**Q2 – Month-wise sales**

| Month | Orders | Sales |
|---|---:|---:|
| 2026-08 | 2 | 6050.00 |
| 2026-09 | 4 | 11900.00 |

**Q3 – Customers with more than three orders:** Nithya Raman – 4 orders.

**Q4 – Average basket value per city**

| City | Average basket |
|---|---:|
| Chennai | 3012.50 |
| Pune | 4400.00 |
| Kochi | 1500.00 |

**Q5 – Orders without payment:** Order 3006, ISHAAN DAS, 27-Sep-2026, 4 days waiting.

**Q6 – Customers with no orders:** Tara Joseph (customer 4, Chennai).

**Q7 – Product-category revenue share**

| Category | Revenue | Share |
|---|---:|---:|
| Electronics | 7600.00 | 42.34% |
| Accessories | 6450.00 | 35.93% |
| Home | 2400.00 | 13.37% |
| Stationery | 1500.00 | 8.36% |

**Q8 – Day with highest sales:** 21-Sep-2026 – 8500.00.

## 2. String, date and mathematical functions

The customer-friendly query returns an uppercase customer label joined with the city, a formatted date, a rounded order total and the number of days since the order. It demonstrates `UPPER`, `CONCAT`, `FORMAT`, `DATEDIFF` and `ROUND`.

## 3. NULL behaviour

There are 7 order-item rows. Three discount values are present (100, 150 and 100); four are NULL.

- `COUNT(*)` = 7 because it counts every row.
- `COUNT(discount)` = 3 because it skips NULL values.
- `AVG(discount)` = 116.67 because it averages the three present values.
- `AVG(ISNULL(discount,0))` = 50.00 because NULL is treated as zero and all seven rows are included.

## 4. MongoDB pipeline results

- Month-wise sales: 2026-08 = 6050 (2 orders); 2026-09 = 11900 (4 orders).
- Top products: Travel Backpack 6450; Wireless Keyboard 4100; Bluetooth Speaker 3500; Study Table Lamp 1900; Sketch Book Set 1500.
- Average basket by city: Pune 4400; Chennai 3012.50; Kochi 1500.
