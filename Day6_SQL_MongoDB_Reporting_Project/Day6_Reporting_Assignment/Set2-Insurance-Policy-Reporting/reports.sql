-- Day 6 - Set 2: Insurance Policy Reporting
CREATE DATABASE InsurancePracticeDB;
GO
USE InsurancePracticeDB;
GO

CREATE TABLE customers (
 customer_id INT PRIMARY KEY, customer_name VARCHAR(100) NOT NULL, birth_date DATE NOT NULL
);
CREATE TABLE agents (
 agent_id INT PRIMARY KEY, agent_name VARCHAR(100) NOT NULL
);
CREATE TABLE policies (
 policy_id INT PRIMARY KEY, policy_no VARCHAR(25) NOT NULL,
 customer_id INT NOT NULL REFERENCES customers(customer_id),
 agent_id INT NOT NULL REFERENCES agents(agent_id),
 product_name VARCHAR(50) NOT NULL, start_date DATE NOT NULL,
 expiry_date DATE NOT NULL, policy_status VARCHAR(20) NOT NULL
);
CREATE TABLE premiums (
 premium_id INT PRIMARY KEY, policy_id INT NOT NULL REFERENCES policies(policy_id),
 premium_amount DECIMAL(12,2) NOT NULL, paid_date DATE NOT NULL
);
CREATE TABLE claims (
 claim_id INT PRIMARY KEY, policy_id INT NOT NULL REFERENCES policies(policy_id),
 claim_amount DECIMAL(12,2) NOT NULL, claim_date DATE NOT NULL
);

INSERT INTO customers VALUES
(1,'Anil Menon','1995-03-18'),(2,'Riya Kapoor','1982-07-11'),(3,'Devika Rao','1968-01-25');
INSERT INTO agents VALUES
(21,'Mohan Iyer'),(22,'Farah Khan'),(23,'Joel Mathew'),(24,'Sana Ali'),(25,'Vivek Nair');
INSERT INTO policies VALUES
(501,'INS-26-7318',1,21,'Motor','2025-11-10','2026-10-28','Active'),
(502,'INS-26-2841',1,22,'Health','2026-06-15','2027-06-15','Active'),
(503,'INS-26-9052',2,23,'Life','2025-12-01','2026-11-05','Active'),
(504,'INS-26-1637',2,24,'Health','2026-08-20','2027-08-20','Active'),
(505,'INS-26-4429',3,25,'Motor','2026-09-01','2027-09-01','Active'),
(506,'INS-24-6180',3,21,'Life','2024-04-01','2026-04-01','Expired');
INSERT INTO premiums VALUES
(1,501,13500,'2025-11-10'),(2,502,19500,'2026-06-15'),
(3,503,26000,'2025-12-01'),(4,504,21500,'2026-08-20'),
(5,505,16500,'2026-09-01'),(6,506,9000,'2024-04-01');
INSERT INTO claims VALUES
(701,501,6500,'2026-06-10'),(702,502,8500,'2026-09-12'),
(703,504,4000,'2026-09-20');
GO

-- Reference date for this practice data: 2026-10-10

-- Q1. Active policies expiring in the next 30 days
SELECT policy_id,CONCAT('XXXX-XXXX-',RIGHT(policy_no,4)) AS masked_policy_no,
       product_name,expiry_date
FROM policies
WHERE policy_status='Active'
AND expiry_date BETWEEN '2026-10-10' AND DATEADD(DAY,30,'2026-10-10');

-- Q2. Premium collected per product
SELECT p.product_name,SUM(pr.premium_amount) AS premium_collected
FROM policies p JOIN premiums pr ON pr.policy_id=p.policy_id
GROUP BY p.product_name ORDER BY premium_collected DESC;

-- Q3. Customers with more than one active policy
SELECT c.customer_name,COUNT(*) AS active_policy_count
FROM customers c JOIN policies p ON p.customer_id=c.customer_id
WHERE p.policy_status='Active'
GROUP BY c.customer_name HAVING COUNT(*)>1;

-- Q4. Claim ratio per product. Aggregate claims separately to avoid duplicate sums.
WITH premium_total AS (
 SELECT p.product_name,SUM(pr.premium_amount) AS premium_amount
 FROM policies p JOIN premiums pr ON pr.policy_id=p.policy_id GROUP BY p.product_name
), claim_total AS (
 SELECT p.product_name,SUM(cl.claim_amount) AS claim_amount
 FROM policies p JOIN claims cl ON cl.policy_id=p.policy_id GROUP BY p.product_name
)
SELECT pt.product_name,pt.premium_amount,ISNULL(ct.claim_amount,0) AS claim_amount,
       ROUND(ISNULL(ct.claim_amount,0)*100.0/pt.premium_amount,2) AS claim_ratio_percent
FROM premium_total pt LEFT JOIN claim_total ct ON ct.product_name=pt.product_name;

-- Q5. Policies which have no claims
SELECT p.policy_id,CONCAT('XXXX-XXXX-',RIGHT(p.policy_no,4)) AS masked_policy_no,p.product_name
FROM policies p LEFT JOIN claims cl ON cl.policy_id=p.policy_id
WHERE cl.claim_id IS NULL;

-- Q6. Average premium by customer age band
SELECT CASE
 WHEN DATEDIFF(YEAR,c.birth_date,'2026-10-10')<30 THEN 'Below 30'
 WHEN DATEDIFF(YEAR,c.birth_date,'2026-10-10')<=50 THEN '30 to 50'
 ELSE 'Above 50' END AS age_band,
 ROUND(AVG(pr.premium_amount),2) AS average_premium
FROM customers c JOIN policies p ON p.customer_id=c.customer_id
JOIN premiums pr ON pr.policy_id=p.policy_id
GROUP BY CASE
 WHEN DATEDIFF(YEAR,c.birth_date,'2026-10-10')<30 THEN 'Below 30'
 WHEN DATEDIFF(YEAR,c.birth_date,'2026-10-10')<=50 THEN '30 to 50'
 ELSE 'Above 50' END;

-- Q7. Number of new policies each month
SELECT FORMAT(start_date,'yyyy-MM') AS policy_month,COUNT(*) AS new_policy_count
FROM policies GROUP BY FORMAT(start_date,'yyyy-MM') ORDER BY policy_month;

-- Q8. Top five agents by premium
SELECT TOP 5 a.agent_name,SUM(pr.premium_amount) AS total_premium
FROM agents a JOIN policies p ON p.agent_id=a.agent_id
JOIN premiums pr ON pr.policy_id=p.policy_id
GROUP BY a.agent_name ORDER BY total_premium DESC;

-- Task 2. DATEADD, DATEDIFF, CASE and string functions: policy age and masked number
SELECT CONCAT('XXXX-XXXX-',RIGHT(policy_no,4)) AS masked_policy_no,
       DATEDIFF(DAY,start_date,'2026-10-10') AS policy_age_days,
       CASE WHEN DATEDIFF(DAY,start_date,'2026-10-10')<90 THEN 'New'
            WHEN DATEDIFF(DAY,start_date,'2026-10-10')<365 THEN 'Mid-term'
            ELSE 'Older policy' END AS policy_age_band,
       DATEADD(DAY,30,start_date) AS first_review_date
FROM policies;
GO
