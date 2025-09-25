-- Task 3: Basic SELECT Queries (MySQL)
-- Run this in MySQL Workbench. This script creates a demo schema and shows SELECT, WHERE, ORDER BY, LIMIT, LIKE, BETWEEN, AND/OR, and JOINs.

-- Adjust the database name if you want; then use it.
DROP DATABASE IF EXISTS demo_selects;
CREATE DATABASE demo_selects;
USE demo_selects;

-- 1) Create tables
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50) NOT NULL,
  last_name  VARCHAR(50) NOT NULL,
  email      VARCHAR(255) UNIQUE,
  city       VARCHAR(100),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
  product_id INT PRIMARY KEY AUTO_INCREMENT,
  name       VARCHAR(100) NOT NULL,
  category   VARCHAR(50) NOT NULL,
  price      DECIMAL(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE orders (
  order_id    INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  order_date  DATE NOT NULL,
  status      VARCHAR(20) NOT NULL,
  CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
  order_item_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id      INT NOT NULL,
  product_id    INT NOT NULL,
  quantity      INT NOT NULL,
  unit_price    DECIMAL(10,2) NOT NULL,
  CONSTRAINT chk_qty CHECK (quantity > 0),
  CONSTRAINT chk_price CHECK (unit_price >= 0),
  CONSTRAINT fk_items_orders FOREIGN KEY (order_id) REFERENCES orders(order_id),
  CONSTRAINT fk_items_products FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 2) Insert sample data
INSERT INTO customers (first_name, last_name, email, city, created_at) VALUES
 ('Alice',  'Nguyen', 'alice@example.com', 'New York',    '2025-01-10 10:00:00'),
 ('Bob',    'Singh',  'bob@example.com',   'San Jose',    '2025-02-05 10:00:00'),
 ('Chloe',  'Cruz',   'chloe@example.com', 'Newark',      '2025-03-15 10:00:00'),
 ('Diego',  'Lopez',  'diego@example.com', 'Dallas',      '2025-04-22 10:00:00'),
 ('Esha',   'Patel',  'esha@example.com',  'New Orleans', '2025-05-02 10:00:00');

INSERT INTO products (name, category, price) VALUES
 ('Noise-Cancelling Headphones', 'Electronics', 199.99),
 ('Bluetooth Speaker',           'Electronics', 79.50),
 ('Yoga Mat',                    'Fitness',     25.00),
 ('Running Shoes',               'Fitness',     120.00),
 ('Coffee Mug',                  'Home',        12.99);

INSERT INTO orders (customer_id, order_date, status) VALUES
 (1, '2025-06-01', 'shipped'),
 (2, '2025-06-03', 'processing'),
 (1, '2025-06-07', 'delivered'),
 (3, '2025-06-10', 'cancelled'),
 (4, '2025-06-11', 'delivered');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
 -- order 1
 (1, 1, 1, 199.99),
 (1, 5, 2, 12.99),
 -- order 2
 (2, 2, 1, 79.50),
 (2, 3, 2, 25.00),
 -- order 3
 (3, 4, 1, 120.00),
 -- order 4 (cancelled)
 (4, 3, 1, 25.00),
 -- order 5
 (5, 2, 1, 79.50),
 (5, 5, 1, 12.99);

-- =========================
-- BASIC SELECT EXAMPLES
-- =========================

-- A) SELECT all columns from a table
SELECT * FROM customers;

-- B) SELECT specific columns
SELECT first_name, last_name, city FROM customers;

-- C) WHERE clause with AND
SELECT *
FROM products
WHERE category = 'Electronics' AND price > 100;

-- D) WHERE with OR
SELECT *
FROM customers
WHERE city = 'New York' OR city = 'Newark';

-- E) LIKE (pattern matching). % any chars, _ single char.
SELECT *
FROM customers
WHERE city LIKE 'New%'; -- cities starting with 'New'

-- F) BETWEEN (inclusive range)
SELECT *
FROM products
WHERE price BETWEEN 20 AND 100;

-- G) ORDER BY ascending and descending
SELECT name, category, price
FROM products
ORDER BY price ASC;  -- lowest first

SELECT name, category, price
FROM products
ORDER BY price DESC; -- highest first

-- H) LIMIT (with optional OFFSET)
SELECT *
FROM customers
ORDER BY created_at DESC
LIMIT 3; -- latest 3 customers

SELECT *
FROM customers
ORDER BY created_at DESC
LIMIT 2 OFFSET 2; -- skip 2, next 2

-- I) Simple JOIN: orders with customer names
SELECT o.order_id, o.order_date, o.status, CONCAT(c.first_name, ' ', c.last_name) AS customer
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_date;

-- J) Aggregation with GROUP BY (bonus)
SELECT o.order_id,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id
ORDER BY order_total DESC;

-- K) Filtering aggregated results with HAVING (bonus)
SELECT c.city,
       COUNT(DISTINCT o.order_id) AS orders_count
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.city
HAVING COUNT(DISTINCT o.order_id) >= 1
ORDER BY orders_count DESC, c.city ASC;
