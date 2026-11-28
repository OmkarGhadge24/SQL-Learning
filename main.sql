-- Basic SQL commands

-- CREATE TABLE departments (
--     department_id SERIAL PRIMARY KEY,
--     department_name VARCHAR(50) NOT NULL,
--     department_head VARCHAR(100) NOT NULL
-- );
-- INSERT INTO departments (department_name, department_head) VALUES
-- ('Sales', 'Alice Johnson'),
-- ('Warehouse', 'Bob Smith'),
-- ('HR', 'Charlie Brown'),
-- ('Marketing', 'Diana Prince');

-- SELECT * FROM departments;

-- CRUD in SQL

-- CREATE TABLE employees (
--     employee_id SERIAL PRIMARY KEY,
--     first_name VARCHAR(50) NOT NULL,
--     last_name VARCHAR(50) NOT NULL,
--     email VARCHAR(100) NOT NULL UNIQUE,
--     phone VARCHAR(20),
--     bio TEXT,
--     job_title VARCHAR(50) NOT NULL,
--     salary INT NOT NULL CHECK (salary > 0),
--     is_active BOOLEAN NOT NULL DEFAULT TRUE,
--     hire_date DATE NOT NULL,
--     last_login TIMESTAMP,
--     employee_type VARCHAR(20) NOT NULL DEFAULT 'full_time' 
--             CHECK (
--                 employee_type IN ('full_time', 'part_time', 'intern')
--             ),
--     employee_status VARCHAR(20) NOT NULL DEFAULT 'active' 
--             CHECK (
--                 employee_status IN ('active', 'on_leave', 'terminated')
--             ),
--     created_at TIMESTAMP NOT NULL DEFAULT now(),
--     department_id INT REFERENCES departments(department_id),
--     manager_id INT REFERENCES employees(employee_id)
-- );
-- INSERT INTO employees (
--     first_name, last_name, email, phone, bio, job_title, salary,
--     is_active, hire_date, last_login, employee_type, employee_status,
--     department_id, manager_id
-- ) VALUES
-- (
--     'Aarav', 'Mehta', 'aarav.mehta@example.com', '+91-98765-43210',
--     'Sales professional based in Mumbai.',
--     'Sales Executive', 650000, TRUE, '2023-04-10', '2026-11-26 09:15:00',
--     'full_time', 'active',
--     (SELECT department_id FROM departments WHERE department_name = 'Sales'), NULL
-- ),
-- (
--     'Priya', 'Sharma', 'priya.sharma@example.com', '+91-98765-43211',
--     'HR specialist based in Delhi.',
--     'HR Executive', 580000, TRUE, '2022-08-15', '2026-11-25 10:30:00',
--     'full_time', 'active',
--     (SELECT department_id FROM departments WHERE department_name = 'HR'), NULL
-- ),
-- (
--     'Rohan', 'Patel', 'rohan.patel@example.com', '+91-98765-43212',
--     'Warehouse coordinator based in Ahmedabad.',
--     'Warehouse Coordinator', 480000, TRUE, '2024-01-08', NULL,
--     'full_time', 'active',
--     (SELECT department_id FROM departments WHERE department_name = 'Warehouse'), NULL
-- ),
-- (
--     'Ananya', 'Iyer', 'ananya.iyer@example.com', '+91-98765-43213',
--     'Marketing associate based in Bengaluru.',
--     'Marketing Associate', 620000, TRUE, '2023-06-19', '2026-11-26 11:05:00',
--     'full_time', 'active',
--     (SELECT department_id FROM departments WHERE department_name = 'Marketing'), NULL
-- ),
-- (
--     'Vikram', 'Nair', 'vikram.nair@example.com', '+91-98765-43214',
--     'Sales manager based in Kochi.',
--     'Sales Manager', 1050000, TRUE, '2021-03-22', '2026-11-26 08:45:00',
--     'full_time', 'active',
--     (SELECT department_id FROM departments WHERE department_name = 'Sales'), NULL
-- ),
-- (
--     'Sneha', 'Kulkarni', 'sneha.kulkarni@example.com', '+91-98765-43215',
--     'HR intern based in Pune.',
--     'HR Intern', 240000, TRUE, '2025-07-01', NULL,
--     'intern', 'active',
--     (SELECT department_id FROM departments WHERE department_name = 'HR'), NULL
-- ),
-- (
--     'Arjun', 'Reddy', 'arjun.reddy@example.com', '+91-98765-43216',
--     'Warehouse supervisor based in Hyderabad.',
--     'Warehouse Supervisor', 720000, TRUE, '2022-11-14', '2026-11-25 17:20:00',
--     'full_time', 'active',
--     (SELECT department_id FROM departments WHERE department_name = 'Warehouse'), NULL
-- ),
-- (
--     'Kavya', 'Menon', 'kavya.menon@example.com', '+91-98765-43217',
--     'Part-time marketing assistant based in Chennai.',
--     'Marketing Assistant', 360000, TRUE, '2024-09-02', '2026-11-24 14:10:00',
--     'part_time', 'active',
--     (SELECT department_id FROM departments WHERE department_name = 'Marketing'), NULL
-- ),
-- (
--     'Rahul', 'Verma', 'rahul.verma@example.com', '+91-98765-43218',
--     'Sales representative based in Jaipur.',
--     'Sales Representative', 540000, TRUE, '2023-02-06', '2026-11-26 12:00:00',
--     'full_time', 'active',
--     (SELECT department_id FROM departments WHERE department_name = 'Sales'), NULL
-- ),
-- (
--     'Neha', 'Desai', 'neha.desai@example.com', '+91-98765-43219',
--     'HR manager based in Surat.',
--     'HR Manager', 980000, TRUE, '2020-05-18', '2026-11-26 09:40:00',
--     'full_time', 'active',
--     (SELECT department_id FROM departments WHERE department_name = 'HR'), NULL
-- );

-- ALTER TABLE employees
--     ADD COLUMN additional_info VARCHAR(100) NOT NULL DEFAULT 'N/A';

-- ALTER TABLE employees
--     RENAME COLUMN additional_info TO more_info;

-- ALTER TABLE employees
--     DROP COLUMN more_info;

-- SELECT * FROM employees;

-- INSERT in SQL

INSERT INTO customers
(
    first_name,
    last_name,
    email,
    phone,
    city,
    country
)
VALUES
(
    'John',
    'Doe',
    'john.doe@example.com',
    '+1-555-1234',
    'Mumbai',
    'India'
);

SELECT * FROM customers;

INSERT INTO categories
(
    category_name,
    description
) 
VALUES
(
    'Gym & Fitness',
    'Equipment and accessories for gym workouts and fitness routines.'
),
(
    'Daily Essentials',
    'Everyday items and supplies for daily use.'
);

SELECT * FROM categories;

-- INSERT INTO departments (department_name, department_head) VALUES
-- ('Customer Support', 'Ethan Hunt');

-- UPDATE in SQL

UPDATE products
SET stock_quantity = 50
WHERE product_id = 16;

SELECT * FROM products;

UPDATE products
SET price = price + 10;

-- DELETE in SQL

DELETE FROM departments
WHERE department_id = 5;

SELECT * FROM departments;

SELECT * FROM Orders;

DELETE FROM orders
WHERE order_id = 2;

SELECT * FROM order_items
WHERE order_id = 2;

SELECT * FROM payments
WHERE order_id = 2;
