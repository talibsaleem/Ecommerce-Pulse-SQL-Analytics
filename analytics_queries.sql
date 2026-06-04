CREATE DATABASE ecommerce_pulse;
USE ecommerce_pulse;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    join_date DATE NOT NULL,
    country VARCHAR(50) DEFAULT 'Pakistan'
);

DESCRIBE users;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    order_date DATE NOT NULL,
    payment_status VARCHAR(50) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

INSERT INTO users (name, email, join_date, country) VALUES
('Talib Saleem', 'talib@example.com', '2026-01-15', 'Pakistan'),
('Ayesha Khan', 'ayesha@example.com', '2026-02-10', 'Pakistan'),
('John Doe', 'john@example.com', '2026-03-01', 'USA'),
('Zainab Ali', 'zainab@example.com', '2026-03-12', 'Pakistan'),
('Ali Reza', 'ali@example.com', '2026-04-05', 'Pakistan');

INSERT INTO products (product_name, category, price, stock) VALUES
('Dell XPS 13 Laptop', 'Electronics', 1500.00, 10),
('Logitech MX Master 3 Mouse', 'Accessories', 99.99, 50),
('Samsung Galaxy S23', 'Electronics', 899.99, 15),
('Mechanical Keyboard', 'Accessories', 120.00, 25),
('Sony WH-1000XM4 Headphones', 'Electronics', 349.99, 20);

INSERT INTO orders (user_id, order_date, payment_status) VALUES
(1, '2026-04-10', 'Paid'),
(2, '2026-04-12', 'Paid'),
(1, '2026-04-15', 'Pending'),
(3, '2026-04-20', 'Paid'),
(4, '2026-04-22', 'Refunded');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), 
(1, 2, 2), 
(2, 3, 1), 
(3, 2, 1), 
(4, 4, 3), 
(5, 5, 1);

SHOW TABLES;

SELECT * FROM users;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;

#----------------------QUESTION------------------#

# how much money did the website make in total?

SELECT SUM(oi.quantity * p.price) AS total_sales
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id;

#show me the stocks that are less than 12?

SELECT product_name , stock
FROM products
WHERE stock < 12;

# "Tell me which category (Electronics or Accessories) has the highest sales on our website, and which one is generating the most revenue?"

SELECT p.category, 
       SUM(oi.quantity) AS total_quantity_sold,
       SUM(oi.quantity * p.price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;


# show me the names of our top users and also tell me that which user spent how much money on our website?

SELECT u.name, 
       COUNT(DISTINCT o.order_id) AS total_orders,
       SUM(oi.quantity * p.price) AS total_spent
FROM users u
JOIN orders o ON u.user_id = o.user_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY u.user_id, u.name
ORDER BY total_spent DESC;


# i want to see order's list.but, can you do that , if status is 'paid' then show "safe , if status is 'pending' then show 'action required' and if status is 'refund' then show 'loss' ?

SELECT order_id, 
       order_date, 
       payment_status,
       CASE 
           WHEN payment_status = 'Paid' THEN 'Safe'
           WHEN payment_status = 'Pending' THEN 'Action Required'
           ELSE 'Loss'
       END AS business_risk
FROM orders;

# i want those users names and emails which had atleast one order from our website. i don't want their names who just make account but don't place any order?

SELECT name, email 
FROM users 
WHERE user_id IN (
    SELECT DISTINCT user_id 
    FROM orders
);


# the master sales query

SELECT o.order_id,
       u.name AS customer_name,
       u.country,
       o.order_date,
       p.product_name,
       p.category,
       oi.quantity,
       (oi.quantity * p.price) AS total_item_price,
       o.payment_status
FROM orders o
JOIN users u ON o.user_id = u.user_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
ORDER BY o.order_id ASC;


#data cleaning

UPDATE users 
SET name = TRIM(name), 
    email = LOWER(TRIM(email))
WHERE user_id > 0;
