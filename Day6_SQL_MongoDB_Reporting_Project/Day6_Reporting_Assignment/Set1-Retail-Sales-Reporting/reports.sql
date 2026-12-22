-- Day 6 - Set 1: Retail Sales Reporting
-- Database: SQL Server

CREATE DATABASE RetailSalesPracticeDB;
GO
USE RetailSalesPracticeDB;
GO

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    order_date DATE NOT NULL
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL,
    discount DECIMAL(10,2) NULL
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    paid_amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL
);

INSERT INTO customers VALUES
(1,'Nithya Raman','Chennai'),
(2,'Kabir Shah','Pune'),
(3,'Ishaan Das','Kochi'),
(4,'Tara Joseph','Chennai');

INSERT INTO products VALUES
(201,'Bluetooth Speaker','Electronics',1800),
(202,'Travel Backpack','Accessories',2200),
(203,'Study Table Lamp','Home',950),
(204,'Steel Bottle','Home',500),
(205,'Sketch Book Set','Stationery',300),
(206,'Wireless Keyboard','Electronics',1400);

INSERT INTO orders VALUES
(3001,1,'2026-08-06'),(3002,1,'2026-08-19'),
(3003,1,'2026-09-04'),(3004,1,'2026-09-21'),
(3005,2,'2026-09-21'),(3006,3,'2026-09-27');

INSERT INTO order_items VALUES
(1,3001,201,2,100),(2,3001,204,1,NULL),
(3,3002,202,1,150),(4,3003,203,2,NULL),
(5,3004,206,3,100),(6,3005,202,2,NULL),
(7,3006,205,5,NULL);

INSERT INTO payments VALUES
(801,3001,4000,'2026-08-06'),(802,3002,2050,'2026-08-19'),
(803,3003,1900,'2026-09-04'),(804,3004,4100,'2026-09-21'),
(805,3005,4400,'2026-09-21');
GO

-- Q1. Top five products by revenue
SELECT TOP 5 p.product_name,
       ROUND(SUM(oi.quantity*p.unit_price-ISNULL(oi.discount,0)),2) AS total_revenue
FROM order_items oi JOIN products p ON p.product_id=oi.product_id
GROUP BY p.product_name ORDER BY total_revenue DESC;

-- Q2. Month-wise sales
SELECT FORMAT(o.order_date,'yyyy-MM') AS sales_month,
       COUNT(DISTINCT o.order_id) AS order_count,
       SUM(oi.quantity*p.unit_price-ISNULL(oi.discount,0)) AS sales_amount
FROM orders o JOIN order_items oi ON oi.order_id=o.order_id
JOIN products p ON p.product_id=oi.product_id
GROUP BY FORMAT(o.order_date,'yyyy-MM') ORDER BY sales_month;

-- Q3. Customers with more than three orders (HAVING)
SELECT c.customer_name,COUNT(o.order_id) AS order_count
FROM customers c JOIN orders o ON o.customer_id=c.customer_id
GROUP BY c.customer_name HAVING COUNT(o.order_id)>3;

-- Q4. Average basket value per city
SELECT c.city,ROUND(AVG(x.basket_total),2) AS average_basket_value
FROM customers c JOIN (
    SELECT o.order_id,o.customer_id,
           SUM(oi.quantity*p.unit_price-ISNULL(oi.discount,0)) AS basket_total
    FROM orders o JOIN order_items oi ON oi.order_id=o.order_id
    JOIN products p ON p.product_id=oi.product_id
    GROUP BY o.order_id,o.customer_id
) x ON x.customer_id=c.customer_id
GROUP BY c.city;

-- Q5. Orders without payment (LEFT JOIN)
SELECT o.order_id,UPPER(c.customer_name) AS customer_name,
       FORMAT(o.order_date,'dd-MMM-yyyy') AS order_date,
       DATEDIFF(DAY,o.order_date,'2026-10-01') AS days_waiting
FROM orders o JOIN customers c ON c.customer_id=o.customer_id
LEFT JOIN payments pay ON pay.order_id=o.order_id
WHERE pay.payment_id IS NULL;

-- Q6. Customers who have not placed an order
SELECT c.customer_id,c.customer_name,c.city
FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id
WHERE o.order_id IS NULL;

-- Q7. Revenue share by product category
SELECT p.category,
       SUM(oi.quantity*p.unit_price-ISNULL(oi.discount,0)) AS category_revenue,
       ROUND(100.0*SUM(oi.quantity*p.unit_price-ISNULL(oi.discount,0))/
       SUM(SUM(oi.quantity*p.unit_price-ISNULL(oi.discount,0))) OVER(),2) AS revenue_share_percent
FROM order_items oi JOIN products p ON p.product_id=oi.product_id
GROUP BY p.category ORDER BY category_revenue DESC;

-- Q8. Date with the highest sales
SELECT TOP 1 o.order_date,
       SUM(oi.quantity*p.unit_price-ISNULL(oi.discount,0)) AS daily_sales
FROM orders o JOIN order_items oi ON oi.order_id=o.order_id
JOIN products p ON p.product_id=oi.product_id
GROUP BY o.order_date ORDER BY daily_sales DESC;

-- Task 2: customer-friendly output using UPPER, CONCAT, DATEDIFF, FORMAT and ROUND
SELECT CONCAT(UPPER(c.customer_name),' - ',c.city) AS customer_label,
       FORMAT(o.order_date,'dd MMM yyyy') AS order_date,
       ROUND(SUM(oi.quantity*p.unit_price-ISNULL(oi.discount,0)),2) AS order_total,
       DATEDIFF(DAY,o.order_date,'2026-10-01') AS days_since_order
FROM orders o JOIN customers c ON c.customer_id=o.customer_id
JOIN order_items oi ON oi.order_id=o.order_id JOIN products p ON p.product_id=oi.product_id
GROUP BY c.customer_name,c.city,o.order_date;

-- Task 3: NULL example. COUNT(*) counts rows; COUNT(discount) skips NULL;
-- AVG(discount) also skips NULL values.
SELECT COUNT(*) AS all_item_rows,COUNT(discount) AS rows_with_discount,
       AVG(discount) AS average_non_null_discount,
       AVG(ISNULL(discount,0)) AS average_if_null_is_zero
FROM order_items;
GO
