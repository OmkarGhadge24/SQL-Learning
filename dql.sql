-- SELECT in SQL

SELECT * FROM products;

SELECT
    product_name,
    price AS product_price,
    stock_quantity
FROM products;

SELECT DISTINCT country FROM customers;

SELECT * 
FROM products
WHERE price > 100;

SELECT * FROM products
WHERE stock_quantity > 0
AND price < 50;

SELECT * FROM products
WHERE price > 50
OR  stock_quantity < 5;

SELECT product_name, price
FROM products
WHERE product_name LIKE 'A%';

SELECT * FROM products
WHERE price BETWEEN 100 AND 300;

SELECT * FROM products
WHERE price NOT BETWEEN 10 AND 100;

SELECT * FROM products
WHERE category_id IN (1, 2, 3);

SELECT * FROM customers
WHERE phone IS NOT NULL;

SELECT 
    first_name,
    last_name,
    COALESCE(phone, 'No phone number') AS phone_number,
    COALESCE(city, 'No city') AS city
FROM customers;

SELECT * FROM products
ORDER BY price DESC;

SELECT * FROM products
ORDER BY price ASC;

SELECT * FROM products
ORDER BY category_id ASC, price DESC;

SELECT * FROM products
ORDER BY price DESC
LIMIT 5;

-- Pagination
-- OFFSET = ( page_number - 1 ) * LIMIT

-- SELECT * FROM products 
-- ORDER BY product_id 
-- LIMIT 5 
-- OFFSET 0;

SELECT * FROM products 
ORDER BY product_id 
LIMIT 5 
OFFSET 5;

-- JOINS in SQL

SELECT o.order_id,
    o.order_date,
    e.first_name,
    e.last_name 
FROM orders AS o
INNER JOIN employees AS e ON o.employee_id = e.employee_id;

SELECT o.order_id,
    o.order_date,
    e.first_name,
    e.last_name 
FROM orders AS o
LEFT JOIN employees AS e ON o.employee_id = e.employee_id;

SELECT o.order_id,
    o.order_date,
    e.first_name,
    e.last_name 
FROM orders AS o
RIGHT JOIN employees AS e ON o.employee_id = e.employee_id;

SELECT o.order_id,
    o.order_date,
    e.first_name,
    e.last_name 
FROM orders AS o
FULL OUTER JOIN employees AS e ON o.employee_id = e.employee_id;

SELECT * 
FROM departments
CROSS JOIN categories;

SELECT c.first_name,
    c.last_name,
    o.order_id,
    o.status,
    o.order_date
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT *
FROM orders AS o
LEFT JOIN payments AS p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

SELECT o.order_id,
    o.order_date,
    c.first_name,
    c.last_name,
    oi.quantity,
    p.product_name,
    ct.category_name
FROM orders AS o
LEFT JOIN customers AS c ON o.customer_id = c.customer_id
LEFT JOIN order_items as oi ON o.order_id = oi.order_id
LEFT JOIN products as p ON oi.product_id = p.product_id
LEFT JOIN categories as ct ON p.category_id = ct.category_id;

SELECT * 
FROM employees AS e
LEFT JOIN employees AS m ON e.manager_id = m.employee_id
WHERE e.manager_id IS NOT NULL;

-- Aggregation in SQL

SELECT COUNT(*) FROM customers;

SELECT COUNT(*) AS customer,
    COUNT(phone) AS customer_phone_no
FROM customers;

SELECT DISTINCT country FROM customers;
SELECT COUNT(DISTINCT country) FROM customers;

SELECT 
    order_item_id,
    product_id,
    unit_price,
    quantity * unit_price AS total_sales
FROM order_items;

SELECT SUM(quantity * unit_price) AS total_sales
FROM order_items;

SELECT ROUND(AVG(price), 2) AS average_price
FROM products;

SELECT MIN(price) AS minimum_price, MAX(price) AS maximum_price
FROM products;

SELECT COUNT(*) AS total_products,
    ROUND(AVG(price), 2) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price 
FROM products;

-- CLOUSE in SQL

SELECT category_id , COUNT(*) 
FROM products
GROUP BY category_id;

SELECT DISTINCT country , COUNT(country) 
FROM customers
GROUP BY country;

SELECT category_id, is_active, COUNT(*)
FROM products
GROUP BY category_id, is_active;

SELECT p.category_id,
    c.category_name,
    COUNT(*) AS total_products
FROM products AS p
LEFT JOIN categories AS c ON p.category_id = c.category_id
GROUP BY p.category_id, c.category_name;
