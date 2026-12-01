-- SELECT in SQL

-- Retrieve every column and row from the products table.
SELECT * FROM products;

-- Retrieve selected product details and give price a clearer output name.
SELECT
    product_name,
    price AS product_price,
    stock_quantity
FROM products;

-- List each country represented in the customers table once.
SELECT DISTINCT country FROM customers;

-- Find products priced above 100.
SELECT * 
FROM products
WHERE price > 100;

-- Find products that are in stock and priced below 50.
SELECT * FROM products
WHERE stock_quantity > 0
AND price < 50;

-- Find products priced above 50 or with fewer than 5 units in stock.
SELECT * FROM products
WHERE price > 50
OR  stock_quantity < 5;

-- Find products whose names begin with the letter A.
SELECT product_name, price
FROM products
WHERE product_name LIKE 'A%';

-- Find products priced between 100 and 300, inclusive.
SELECT * FROM products
WHERE price BETWEEN 100 AND 300;

-- Find products priced outside the range from 10 to 100.
SELECT * FROM products
WHERE price NOT BETWEEN 10 AND 100;

-- Find products belonging to categories 1, 2, or 3.
SELECT * FROM products
WHERE category_id IN (1, 2, 3);

-- Find customers who have a phone number.
SELECT * FROM customers
WHERE phone IS NOT NULL;

-- Show customer names and replace missing phone numbers or cities with fallback text.
SELECT 
    first_name,
    last_name,
    COALESCE(phone, 'No phone number') AS phone_number,
    COALESCE(city, 'No city') AS city
FROM customers;

-- List products from highest price to lowest price.
SELECT * FROM products
ORDER BY price DESC;

-- List products from lowest price to highest price.
SELECT * FROM products
ORDER BY price ASC;

-- Sort products by category, then show the most expensive products first within each category.
SELECT * FROM products
ORDER BY category_id ASC, price DESC;

-- Retrieve the five most expensive products.
SELECT * FROM products
ORDER BY price DESC
LIMIT 5;

-- Pagination
-- OFFSET = ( page_number - 1 ) * LIMIT

-- Example: retrieve the first page of five products, ordered by product ID.
-- SELECT * FROM products 
-- ORDER BY product_id 
-- LIMIT 5 
-- OFFSET 0;

-- Retrieve the second page of five products, ordered by product ID.
SELECT * FROM products 
ORDER BY product_id 
LIMIT 5 
OFFSET 5;

-- JOINS in SQL

-- Match orders with their employees, returning only orders that have a matching employee.
SELECT o.order_id,
    o.order_date,
    e.first_name,
    e.last_name 
FROM orders AS o
INNER JOIN employees AS e ON o.employee_id = e.employee_id;

-- Show every order and include employee details when a matching employee exists.
SELECT o.order_id,
    o.order_date,
    e.first_name,
    e.last_name 
FROM orders AS o
LEFT JOIN employees AS e ON o.employee_id = e.employee_id;

-- Show every employee and include their orders when matching orders exist.
SELECT o.order_id,
    o.order_date,
    e.first_name,
    e.last_name 
FROM orders AS o
RIGHT JOIN employees AS e ON o.employee_id = e.employee_id;

-- Show all orders and employees, matching them where possible.
SELECT o.order_id,
    o.order_date,
    e.first_name,
    e.last_name 
FROM orders AS o
FULL OUTER JOIN employees AS e ON o.employee_id = e.employee_id;

-- Return every possible pairing of departments and categories.
SELECT * 
FROM departments
CROSS JOIN categories;

-- Find customers who have no matching orders.
SELECT c.first_name,
    c.last_name,
    o.order_id,
    o.status,
    o.order_date
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Find orders that have no matching payment.
SELECT *
FROM orders AS o
LEFT JOIN payments AS p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

-- Show order details together with customer, item, product, and category information where available.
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

-- Show employees who have a manager, along with the matching manager's employee record.
SELECT * 
FROM employees AS e
LEFT JOIN employees AS m ON e.manager_id = m.employee_id
WHERE e.manager_id IS NOT NULL;

-- Aggregation in SQL

-- Count the total number of customers.
SELECT COUNT(*) FROM customers;

-- Count all customers and count how many have a phone number.
SELECT COUNT(*) AS customer,
    COUNT(phone) AS customer_phone_no
FROM customers;

-- List each customer country once.
SELECT DISTINCT country FROM customers;

-- Count how many distinct countries are represented among customers.
SELECT COUNT(DISTINCT country) FROM customers;

-- Calculate the sales amount for each order item.
SELECT 
    order_item_id,
    product_id,
    unit_price,
    quantity * unit_price AS total_sales
FROM order_items;

-- Calculate total sales across all order items.
SELECT SUM(quantity * unit_price) AS total_sales
FROM order_items;

-- Calculate the average product price, rounded to two decimal places.
SELECT ROUND(AVG(price), 2) AS average_price
FROM products;

-- Find the minimum and maximum product prices.
SELECT MIN(price) AS minimum_price, MAX(price) AS maximum_price
FROM products;

-- Summarize the product count, average price, minimum price, and maximum price.
SELECT COUNT(*) AS total_products,
    ROUND(AVG(price), 2) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price 
FROM products;

-- GROUP BY in SQL

-- Count the products in each category.
SELECT category_id , COUNT(*) 
FROM products
GROUP BY category_id;

-- Count the customers in each country.
SELECT DISTINCT country , COUNT(country) 
FROM customers
GROUP BY country;

-- Count products for each combination of category and active status.
SELECT category_id, is_active, COUNT(*)
FROM products
GROUP BY category_id, is_active;

-- Show each category name and the number of products in that category.
SELECT p.category_id,
    c.category_name,
    COUNT(*) AS total_products
FROM products AS p
LEFT JOIN categories AS c ON p.category_id = c.category_id
GROUP BY p.category_id, c.category_name;

-- Calculate the total salary for each department and show its name.
SELECT e.department_id,
    SUM(e.salary) AS total_dept_salary,
    d.department_name
FROM employees AS e
LEFT JOIN departments AS d ON e.department_id = d.department_id
GROUP BY e.department_id, d.department_name;

-- Count orders and calculate sales for each order status.
SELECT COUNT(*) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_sales,
    o.status
FROM orders AS o
LEFT JOIN order_items AS oi ON o.order_id = oi.order_id
GROUP BY o.status;

-- Find departments that have more than two employees.
SELECT department_id,
    COUNT(*),
    SUM(salary) AS total_dept_salary
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 2;

-- SUBQUERY in SQL

-- First way: find customers with cancelled orders by joining customers to orders.
-- 1st way
SELECT c.customer_id,
    o.status
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id
WHERE o.status = 'cancelled';

-- Second way: find customers with cancelled orders using an IN subquery.
-- 2nd Way
SELECT * FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders WHERE status = 'cancelled'
);

-- Find products priced above the average price of all products.
SELECT * FROM products
WHERE price > (
    SELECT ROUND(AVG(price), 2) FROM products
);

-- First way: calculate sales per category and keep categories with sales above 500 using HAVING.
-- 1st way
SELECT
    p.category_id,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM order_items as oi
LEFT JOIN products as p ON p.product_id = oi.product_id
GROUP BY p.category_id
HAVING SUM(oi.quantity * oi.unit_price) > 500;

-- Second way: calculate sales per category in a subquery, then filter the results above 500.
-- 2nd way
SELECT * FROM (
    SELECT
    p.category_id,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM order_items as oi
LEFT JOIN products as p ON p.product_id = oi.product_id
GROUP BY p.category_id
) WHERE total_sales > 500;

-- Calculate sales per category in a derived table, then show each matching category name.
SELECT 
    c.category_name,
    stats_table.total_sales
FROM (
    SELECT
    p.category_id,
    SUM(oi.quantity * oi.unit_price) AS total_sales
        FROM order_items as oi
        LEFT JOIN products as p ON p.product_id = oi.product_id
        GROUP BY p.category_id
) AS stats_table
LEFT JOIN categories AS c ON c.category_id = stats_table.category_id;

-- CTE in SQL

-- Use a CTE to calculate sales per category and show the corresponding category names.
WITH category_stats AS (
    SELECT
    p.category_id,
    SUM(oi.quantity * oi.unit_price) AS total_sales
        FROM order_items as oi
        LEFT JOIN products as p ON p.product_id = oi.product_id
        GROUP BY p.category_id
) SELECT 
        c.category_name, 
        category_stats.total_sales
FROM category_stats
LEFT JOIN categories AS c ON c.category_id = category_stats.category_id;

-- Use CTEs to find the highest-selling category and show its name and sales total.
WITH category_stats AS (
    SELECT
    p.category_id,
    SUM(oi.quantity * oi.unit_price) AS total_sales
        FROM order_items as oi
        LEFT JOIN products as p ON p.product_id = oi.product_id
        GROUP BY p.category_id
),
high_sale_category AS (
    SELECT * FROM category_stats
    ORDER BY total_sales DESC
    LIMIT 1
)
SELECT c.category_name,
    high_sale_category.total_sales
FROM high_sale_category
LEFT JOIN categories AS c ON c.category_id = high_sale_category.category_id;

-- Calculate completed-order spending per customer and compare it with the average customer spend.
WITH customer_total_spend AS (
    SELECT o.customer_id,
    SUM(oi.quantity * oi.unit_price) AS customer_spend
        FROM orders AS o
        LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
        WHERE o.status = 'completed'
        GROUP BY o.customer_id
)
SELECT cts.customer_id,
    cts.customer_spend,
    ROUND((SELECT AVG(customer_spend) FROM customer_total_spend), 2) AS avg_spend,
    cts.customer_spend > (SELECT AVG(customer_spend) FROM customer_total_spend)
FROM customer_total_spend AS cts;

-- Window Func in SQL

-- Calculate the sum of product prices for each category.
SELECT 
    category_id,
    SUM(price) as product_sum
FROM products
GROUP BY category_id;

-- Show each product with the total product price for its category.
SELECT
    *,
    SUM(price) OVER (PARTITION BY category_id) as category_total_price
FROM products;

-- Show each product with the average price across all products.
SELECT 
    *,
    AVG(price) OVER () as avg_price
FROM products;

-- Number products by descending price and show their rank and dense rank.
SELECT 
    product_name,
    price,
    ROW_NUMBER() OVER (ORDER BY price DESC) as prod_row_num,
    RANK() OVER (ORDER BY price DESC) as prod_rank,
    DENSE_RANK() OVER (ORDER BY price DESC) as prod_dense_rank
FROM products;

-- UNION in SQL 

-- Combine employee and customer names into one list, labeling each row by role.
SELECT first_name,last_name,  'employee' as role FROM employees
UNION
SELECT first_name, last_name, 'customer' as role FROM customers;

-- Create an index on customer email values.
CREATE INDEX idx_customer_email ON customers(email);
