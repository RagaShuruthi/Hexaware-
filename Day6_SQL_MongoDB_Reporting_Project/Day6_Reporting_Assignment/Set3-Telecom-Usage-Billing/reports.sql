-- Day 6 - Set 3: Telecom Usage and Billing Reporting
CREATE DATABASE TelecomPracticeDB;
GO
USE TelecomPracticeDB;
GO

CREATE TABLE plans (
 plan_id INT PRIMARY KEY, plan_name VARCHAR(60) NOT NULL,
 monthly_fee DECIMAL(10,2) NOT NULL, data_limit_gb DECIMAL(6,2) NOT NULL
);
CREATE TABLE subscribers (
 subscriber_id INT PRIMARY KEY, subscriber_name VARCHAR(100) NOT NULL,
 circle VARCHAR(40) NOT NULL, plan_id INT NOT NULL REFERENCES plans(plan_id)
);
CREATE TABLE call_records (
 record_id INT PRIMARY KEY, subscriber_id INT NOT NULL REFERENCES subscribers(subscriber_id),
 call_minutes INT NOT NULL, data_gb DECIMAL(6,2) NOT NULL, usage_date DATE NOT NULL
);
CREATE TABLE invoices (
 invoice_id INT PRIMARY KEY, subscriber_id INT NOT NULL REFERENCES subscribers(subscriber_id),
 invoice_date DATE NOT NULL, due_date DATE NOT NULL,
 invoice_amount DECIMAL(10,2) NOT NULL, payment_status VARCHAR(15) NOT NULL
);

INSERT INTO plans VALUES
(1,'Starter 299',299,6),(2,'Plus 499',499,12),(3,'Max 799',799,40);
INSERT INTO subscribers VALUES
(101,'Aditi Nair','Chennai',1),(102,'Rohan Das','Chennai',2),
(103,'Mira Shah','Bengaluru',3),(104,'Arjun Pillai','Bengaluru',2),
(105,'Neel Roy','Mumbai',1);
INSERT INTO call_records VALUES
(1,101,100,3.00,'2026-09-08'),(2,101,80,4.00,'2026-09-19'),
(3,102,200,7.00,'2026-09-12'),(4,103,450,28.00,'2026-09-21'),
(5,104,150,13.00,'2026-09-25');
INSERT INTO invoices VALUES
(6101,101,'2026-09-01','2026-09-10',349,'Unpaid'),
(6102,102,'2026-09-01','2026-09-15',499,'Paid'),
(6103,103,'2026-09-01','2026-10-05',799,'Paid'),
(6104,104,'2026-09-01','2026-09-20',549,'Unpaid'),
(6105,105,'2026-08-01','2026-08-15',299,'Paid');
GO

-- Reference date used in the overdue report: 2026-10-14

-- Q1. Total call minutes for each plan
SELECT p.plan_name,ISNULL(SUM(cr.call_minutes),0) AS total_call_minutes
FROM plans p LEFT JOIN subscribers s ON s.plan_id=p.plan_id
LEFT JOIN call_records cr ON cr.subscriber_id=s.subscriber_id
GROUP BY p.plan_name;

-- Q2. Subscribers whose total data use is above their plan limit
SELECT s.subscriber_id,s.subscriber_name,p.data_limit_gb,
       SUM(cr.data_gb) AS used_data_gb
FROM subscribers s JOIN plans p ON p.plan_id=s.plan_id
JOIN call_records cr ON cr.subscriber_id=s.subscriber_id
GROUP BY s.subscriber_id,s.subscriber_name,p.data_limit_gb
HAVING SUM(cr.data_gb)>p.data_limit_gb;

-- Q3. Month-wise invoice revenue
SELECT FORMAT(invoice_date,'yyyy-MM') AS billing_month,
       SUM(invoice_amount) AS total_revenue
FROM invoices GROUP BY FORMAT(invoice_date,'yyyy-MM')
ORDER BY billing_month;

-- Q4. Unpaid invoices overdue by more than 15 days
SELECT CONCAT('BILL-',FORMAT(invoice_date,'yyyyMM'),'-',
       RIGHT('0000'+CAST(invoice_id AS VARCHAR(10)),4)) AS formatted_invoice_no,
       subscriber_id,due_date,DATEDIFF(DAY,due_date,'2026-10-14') AS days_overdue,
       CASE WHEN payment_status='Paid' THEN 'Paid'
            WHEN DATEDIFF(DAY,due_date,'2026-10-14')>15 THEN 'Overdue'
            ELSE 'Due soon' END AS due_status
FROM invoices
WHERE payment_status='Unpaid'
AND DATEDIFF(DAY,due_date,'2026-10-14')>15;

-- Q5. Subscribers without any usage rows
SELECT s.subscriber_id,s.subscriber_name,s.circle
FROM subscribers s LEFT JOIN call_records cr ON cr.subscriber_id=s.subscriber_id
WHERE cr.record_id IS NULL;

-- Q6. Average revenue per user by circle
SELECT s.circle,ROUND(SUM(i.invoice_amount)*1.0/COUNT(DISTINCT s.subscriber_id),2) AS arpu
FROM subscribers s JOIN invoices i ON i.subscriber_id=s.subscriber_id
GROUP BY s.circle;

-- Q7. Plan popularity
SELECT p.plan_name,COUNT(s.subscriber_id) AS subscriber_count
FROM plans p LEFT JOIN subscribers s ON s.plan_id=p.plan_id
GROUP BY p.plan_name ORDER BY subscriber_count DESC;

-- Q8. Top ten subscribers by data consumption
SELECT TOP 10 s.subscriber_id,s.subscriber_name,
       ISNULL(SUM(cr.data_gb),0) AS total_data_gb
FROM subscribers s LEFT JOIN call_records cr ON cr.subscriber_id=s.subscriber_id
GROUP BY s.subscriber_id,s.subscriber_name
ORDER BY total_data_gb DESC;

-- Task 2. String/date functions: formatted bill number and due status
SELECT CONCAT('BILL-',RIGHT('0000'+CAST(invoice_id AS VARCHAR(10)),4)) AS invoice_number,
       UPPER(payment_status) AS payment_status,
       FORMAT(due_date,'dd-MMM-yyyy') AS formatted_due_date,
       DATEDIFF(DAY,due_date,'2026-10-14') AS days_from_due_date,
       CASE WHEN payment_status='Paid' THEN 'Completed'
            WHEN due_date<'2026-10-14' THEN 'Payment late'
            ELSE 'Payment pending' END AS due_date_status
FROM invoices;

-- Task 3. NULL effect on SUM and AVG after LEFT JOIN.
-- Subscriber 105 has no usage, so its call_minutes value is NULL in the joined result.
SELECT COUNT(*) AS joined_rows,COUNT(cr.call_minutes) AS rows_with_usage,
       SUM(cr.call_minutes) AS total_call_minutes,
       AVG(CAST(cr.call_minutes AS FLOAT)) AS average_existing_usage,
       AVG(CAST(ISNULL(cr.call_minutes,0) AS FLOAT)) AS average_with_missing_as_zero
FROM subscribers s LEFT JOIN call_records cr ON cr.subscriber_id=s.subscriber_id;
GO
