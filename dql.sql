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
