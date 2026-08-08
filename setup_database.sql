-- ============================================
-- SQL PRACTICE DATABASE SETUP
-- Run this file first to create your practice environment
-- ============================================

-- Create the practice database
DROP DATABASE IF EXISTS sql_practice;
CREATE DATABASE sql_practice;
\c sql_practice;

-- ============================================
-- TABLES
-- ============================================

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    department_id INT,
    manager_id INT,
    salary NUMERIC(10,2),
    commission_pct NUMERIC(4,2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(12,2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(12,2),
    department_id INT
);

CREATE TABLE employee_projects (
    employee_id INT,
    project_id INT,
    hours_worked NUMERIC(5,2),
    role VARCHAR(50),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    order_date DATE NOT NULL,
    required_date DATE,
    shipped_date DATE,
    ship_address VARCHAR(200),
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL,
    discount NUMERIC(4,2) DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price NUMERIC(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    supplier VARCHAR(100)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    country VARCHAR(50),
    signup_date DATE
);

CREATE TABLE salaries_history (
    id SERIAL PRIMARY KEY,
    employee_id INT,
    salary NUMERIC(10,2),
    effective_date DATE,
    end_date DATE
);

-- ============================================
-- SAMPLE DATA
-- ============================================

-- Departments
INSERT INTO departments (department_name, location, budget) VALUES
('Engineering', 'Building A', 500000),
('Marketing', 'Building B', 200000),
('Sales', 'Building B', 300000),
('Human Resources', 'Building C', 150000),
('Finance', 'Building C', 250000),
('Support', 'Building D', 180000);

-- Employees
INSERT INTO employees (first_name, last_name, email, phone, hire_date, job_title, department_id, manager_id, salary, commission_pct, is_active) VALUES
('John', 'Smith', 'john.smith@company.com', '555-0101', '2018-03-15', 'Senior Engineer', 1, NULL, 95000, NULL, TRUE),
('Jane', 'Doe', 'jane.doe@company.com', '555-0102', '2019-06-20', 'Engineer', 1, 1, 75000, NULL, TRUE),
('Mike', 'Johnson', 'mike.j@company.com', '555-0103', '2020-01-10', 'Junior Engineer', 1, 1, 55000, NULL, TRUE),
('Sarah', 'Williams', 'sarah.w@company.com', '555-0104', '2017-09-01', 'Marketing Director', 2, NULL, 110000, NULL, TRUE),
('Tom', 'Brown', 'tom.b@company.com', '555-0105', '2021-02-15', 'Marketing Specialist', 2, 4, 60000, 0.05, TRUE),
('Lisa', 'Davis', 'lisa.d@company.com', '555-0106', '2019-11-30', 'Sales Manager', 3, NULL, 90000, 0.10, TRUE),
('David', 'Wilson', 'david.w@company.com', '555-0107', '2020-07-22', 'Sales Representative', 3, 6, 50000, 0.15, TRUE),
('Emma', 'Miller', 'emma.m@company.com', '555-0108', '2021-04-18', 'Sales Representative', 3, 6, 48000, 0.12, TRUE),
('Chris', 'Garcia', 'chris.g@company.com', '555-0109', '2018-08-05', 'HR Manager', 4, NULL, 85000, NULL, TRUE),
('Amy', 'Martinez', 'amy.m@company.com', '555-0110', '2022-01-12', 'HR Specialist', 4, 9, 52000, NULL, TRUE),
('Robert', 'Anderson', 'robert.a@company.com', '555-0111', '2019-03-25', 'Finance Director', 5, NULL, 105000, NULL, TRUE),
('Jennifer', 'Taylor', 'jennifer.t@company.com', '555-0112', '2020-09-08', 'Accountant', 5, 11, 65000, NULL, TRUE),
('Kevin', 'Thomas', 'kevin.t@company.com', '555-0113', '2021-06-14', 'Support Lead', 6, NULL, 70000, NULL, TRUE),
('Maria', 'Lee', 'maria.l@company.com', '555-0114', '2022-03-01', 'Support Specialist', 6, 13, 45000, NULL, TRUE),
('James', 'Clark', 'james.c@company.com', '555-0115', '2023-01-05', 'Junior Engineer', 1, 1, 52000, NULL, FALSE);

-- Customers
INSERT INTO customers (first_name, last_name, email, city, country, signup_date) VALUES
('Alice', 'Cooper', 'alice@email.com', 'New York', 'USA', '2020-01-15'),
('Bob', 'Lee', 'bob@email.com', 'San Francisco', 'USA', '2020-03-22'),
('Charlie', 'Park', 'charlie@email.com', 'London', 'UK', '2019-11-08'),
('Diana', 'Kim', 'diana@email.com', 'Seoul', 'South Korea', '2021-02-14'),
('Edward', 'Chen', 'edward@email.com', 'Taipei', 'Taiwan', '2020-07-30'),
('Fiona', 'Singh', 'fiona@email.com', 'Mumbai', 'India', '2019-08-12'),
('George', 'Muller', 'george@email.com', 'Berlin', 'Germany', '2021-05-20'),
('Hannah', 'Sato', 'hannah@email.com', 'Tokyo', 'Japan', '2020-10-05'),
('Ivan', 'Petrov', 'ivan@email.com', 'Moscow', 'Russia', '2019-12-01'),
('Julia', 'Santos', 'julia@email.com', 'Sao Paulo', 'Brazil', '2022-01-10');

-- Products
INSERT INTO products (product_name, category, price, stock_quantity, supplier) VALUES
('Laptop Pro 15', 'Electronics', 1299.99, 50, 'TechCorp'),
('Wireless Mouse', 'Electronics', 29.99, 200, 'TechCorp'),
('Mechanical Keyboard', 'Electronics', 89.99, 150, 'TechCorp'),
('USB-C Hub', 'Electronics', 49.99, 100, 'AccessoryPlus'),
('Monitor 27"', 'Electronics', 399.99, 30, 'DisplayTech'),
('Desk Lamp', 'Furniture', 34.99, 80, 'OfficeGoods'),
('Ergonomic Chair', 'Furniture', 599.99, 25, 'OfficeGoods'),
('Standing Desk', 'Furniture', 449.99, 15, 'OfficeGoods'),
('Notebook Set', 'Stationery', 12.99, 500, 'PaperCo'),
('Pen Pack', 'Stationery', 8.99, 1000, 'PaperCo');

-- Projects
INSERT INTO projects (project_name, start_date, end_date, budget, department_id) VALUES
('Website Redesign', '2023-01-01', '2023-06-30', 150000, 1),
('Mobile App', '2023-03-15', '2023-12-31', 300000, 1),
('Q1 Marketing Campaign', '2023-01-01', '2023-03-31', 80000, 2),
('CRM Implementation', '2023-02-01', '2023-09-30', 200000, 6),
('Data Migration', '2023-04-01', '2023-08-31', 120000, 1);

-- Employee Projects
INSERT INTO employee_projects (employee_id, project_id, hours_worked, role) VALUES
(1, 1, 200, 'Tech Lead'),
(1, 2, 150, 'Architect'),
(2, 1, 300, 'Developer'),
(2, 2, 250, 'Developer'),
(3, 2, 200, 'Junior Dev'),
(3, 5, 100, 'Junior Dev'),
(4, 3, 180, 'Project Lead'),
(5, 3, 220, 'Coordinator'),
(6, 4, 160, 'Consultant'),
(7, 4, 200, 'Analyst'),
(12, 4, 120, 'Finance Lead'),
(13, 4, 180, 'Support Lead'),
(1, 5, 100, 'Advisor'),
(15, 2, 80, 'Junior Dev');

-- Orders
INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, ship_address, status) VALUES
(1, 7, '2023-01-10', '2023-01-17', '2023-01-15', '123 Main St, New York', 'delivered'),
(2, 7, '2023-01-20', '2023-01-27', '2023-01-25', '456 Oak Ave, San Francisco', 'delivered'),
(3, 8, '2023-02-05', '2023-02-12', '2023-02-10', '789 High St, London', 'delivered'),
(1, 7, '2023-02-15', '2023-02-22', '2023-02-20', '123 Main St, New York', 'delivered'),
(4, 8, '2023-03-01', '2023-03-08', '2023-03-05', '101 Gangnam-gu, Seoul', 'delivered'),
(5, 7, '2023-03-10', '2023-03-17', NULL, '202 Xinyi District, Taipei', 'pending'),
(6, 8, '2023-03-15', '2023-03-22', '2023-03-20', '303 Andheri, Mumbai', 'shipped'),
(2, 7, '2023-04-01', '2023-04-08', NULL, '456 Oak Ave, San Francisco', 'pending'),
(7, 8, '2023-04-05', '2023-04-12', '2023-04-10', '404 Mitte, Berlin', 'delivered'),
(8, 7, '2023-04-10', '2023-04-17', NULL, '505 Shibuya, Tokyo', 'pending'),
(9, 8, '2023-04-15', '2023-04-22', '2023-04-18', '606 Moscow Center', 'shipped'),
(10, 7, '2023-05-01', '2023-05-08', NULL, '707 Paulista, Sao Paulo', 'pending'),
(1, 8, '2023-05-10', '2023-05-17', '2023-05-15', '123 Main St, New York', 'delivered'),
(3, 7, '2023-05-20', '2023-05-27', '2023-05-25', '789 High St, London', 'delivered'),
(4, 8, '2023-06-01', '2023-06-08', NULL, '101 Gangnam-gu, Seoul', 'pending');

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 2, 1299.99, 0.00),
(1, 2, 3, 29.99, 0.00),
(2, 5, 1, 399.99, 0.05),
(2, 3, 2, 89.99, 0.00),
(3, 1, 1, 1299.99, 0.10),
(3, 4, 2, 49.99, 0.00),
(4, 7, 2, 599.99, 0.05),
(4, 6, 4, 34.99, 0.00),
(5, 2, 5, 29.99, 0.00),
(5, 10, 10, 8.99, 0.00),
(6, 8, 1, 449.99, 0.00),
(6, 9, 3, 12.99, 0.00),
(7, 1, 1, 1299.99, 0.00),
(7, 3, 1, 89.99, 0.00),
(8, 5, 2, 399.99, 0.10),
(9, 7, 1, 599.99, 0.00),
(9, 6, 2, 34.99, 0.00),
(10, 2, 10, 29.99, 0.05),
(11, 1, 3, 1299.99, 0.05),
(11, 4, 5, 49.99, 0.00),
(12, 9, 20, 12.99, 0.00),
(12, 10, 20, 8.99, 0.00),
(13, 5, 3, 399.99, 0.00),
(14, 8, 2, 449.99, 0.10),
(14, 6, 5, 34.99, 0.00),
(15, 1, 1, 1299.99, 0.00),
(15, 2, 5, 29.99, 0.00);

-- Salary History
INSERT INTO salaries_history (employee_id, salary, effective_date, end_date) VALUES
(1, 80000, '2018-03-15', '2019-03-14'),
(1, 88000, '2019-03-15', '2021-03-14'),
(1, 95000, '2021-03-15', NULL),
(2, 65000, '2019-06-20', '2021-06-19'),
(2, 75000, '2021-06-20', NULL),
(3, 48000, '2020-01-10', '2022-01-09'),
(3, 55000, '2022-01-10', NULL),
(4, 95000, '2017-09-01', '2020-08-31'),
(4, 110000, '2020-09-01', NULL),
(6, 78000, '2019-11-30', '2021-11-29'),
(6, 90000, '2021-11-30', NULL),
(7, 42000, '2020-07-22', '2022-07-21'),
(7, 50000, '2022-07-22', NULL);

-- Create indexes for performance
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_emp_manager ON employees(manager_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_employee ON orders(employee_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);

\echo '============================================='
\echo 'Database setup complete!'
\echo 'Tables created: employees, departments, projects,'
\echo 'employee_projects, orders, order_items, products,'
\echo 'customers, salaries_history'
\echo '============================================='
