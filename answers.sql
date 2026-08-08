-- ============================================
-- SQL INTERVIEW QUESTIONS - ANSWER KEY
-- Database: sql_practice
-- Order: Easy → Hard, Common → Less Common
-- ============================================
\c sql_practice;

-- ============================================
-- LEVEL 1: BASIC QUERIES
-- ============================================

-- Q1: Select all employees with their first and last name
SELECT first_name, last_name FROM employees;

-- Q2: Get all departments with their locations
SELECT department_name, location FROM departments;

-- Q3: Find all active employees
SELECT * FROM employees WHERE is_active = TRUE;

-- Q4: Get employees hired after 2021-01-01
SELECT * FROM employees WHERE hire_date > '2021-01-01';

-- Q5: Find all products that cost more than $100
SELECT * FROM products WHERE price > 100;

-- Q6: Get all unique job titles
SELECT DISTINCT job_title FROM employees;

-- Q7: Find employees whose name starts with 'J'
SELECT * FROM employees WHERE first_name LIKE 'J%';

-- Q8: Get all orders that are pending
SELECT * FROM orders WHERE status = 'pending';


-- ============================================
-- LEVEL 2: SORTING & LIMITING
-- ============================================

-- Q9: Get top 5 highest paid employees
SELECT * FROM employees ORDER BY salary DESC LIMIT 5;

-- Q10: Get the 3 most recent orders
SELECT * FROM orders ORDER BY order_date DESC LIMIT 3;

-- Q11: Get employees sorted by salary (highest first), then by last name
SELECT * FROM employees ORDER BY salary DESC, last_name ASC;

-- Q12: Get the bottom 3 cheapest products
SELECT * FROM products ORDER BY price ASC LIMIT 3;


-- ============================================
-- LEVEL 3: PATTERN & NULL HANDLING
-- ============================================

-- Q13: Find employees whose job title contains 'engineer' (case-insensitive)
SELECT first_name, last_name, job_title
FROM employees
WHERE job_title ILIKE '%engineer%';

-- Q14: Find products with price between 50 and 200
SELECT * FROM products
WHERE price BETWEEN 50 AND 200;

-- Q15: Find employees without a phone number
SELECT first_name, last_name, phone
FROM employees
WHERE phone IS NULL;

-- Q16: Find employees who have a commission
SELECT first_name, last_name, commission_pct
FROM employees
WHERE commission_pct IS NOT NULL;

-- Q17: Find employees whose job title does NOT contain 'Manager'
SELECT first_name, last_name, job_title
FROM employees
WHERE job_title NOT LIKE '%Manager%';


-- ============================================
-- LEVEL 4: AGGREGATION & GROUPING
-- ============================================

-- Q18: Count the number of employees in each department
SELECT department_id, COUNT(*) as employee_count
FROM employees
GROUP BY department_id;

-- Q19: Get the average salary per department
SELECT department_id, ROUND(AVG(salary), 2) as avg_salary
FROM employees
GROUP BY department_id;

-- Q20: Find the total budget of all projects per department
SELECT department_id, SUM(budget) as total_budget
FROM projects
GROUP BY department_id;

-- Q21: Get the maximum and minimum salary in the company
SELECT MAX(salary) as max_salary, MIN(salary) as min_salary
FROM employees;

-- Q22: Count how many orders each customer has placed
SELECT customer_id, COUNT(*) as order_count
FROM orders
GROUP BY customer_id;

-- Q23: Find departments with more than 2 employees
SELECT department_id, COUNT(*) as emp_count
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 2;

-- Q24: Get total revenue per product category
SELECT p.category, SUM(oi.quantity * oi.unit_price) as total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category;

-- Q25: Find the average order value per customer
SELECT c.customer_id, c.first_name, c.last_name,
       ROUND(AVG(oi.quantity * oi.unit_price), 2) as avg_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name;


-- ============================================
-- LEVEL 5: JOINS
-- ============================================

-- Q26: Get all employees with their department names
SELECT e.first_name, e.last_name, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

-- Q27: List all employees including those without a department
SELECT e.first_name, e.last_name, d.department_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id;

-- Q28: Get all orders with customer names and employee names
SELECT o.order_id,
       CONCAT(c.first_name, ' ', c.last_name) as customer_name,
       CONCAT(e.first_name, ' ', e.last_name) as employee_name,
       o.order_date, o.status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.employee_id = e.employee_id;

-- Q29: Find products that have never been ordered
SELECT p.*
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;

-- Q30: Get employees who work on the 'Website Redesign' project
SELECT DISTINCT e.first_name, e.last_name
FROM employees e
JOIN employee_projects ep ON e.employee_id = ep.employee_id
JOIN projects p ON ep.project_id = p.project_id
WHERE p.project_name = 'Website Redesign';

-- Q31: List all projects with the number of employees working on them
SELECT p.project_name, COUNT(ep.employee_id) as num_employees
FROM projects p
LEFT JOIN employee_projects ep ON p.project_id = ep.project_id
GROUP BY p.project_name;

-- Q32: Find employees who earn more than their manager
SELECT e.first_name, e.last_name, e.salary,
       m.first_name as manager_name, m.salary as manager_salary
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id
WHERE e.salary > m.salary;

-- Q33: Get pairs of employees who work on the same project
SELECT e1.first_name || ' ' || e1.last_name as employee_1,
       e2.first_name || ' ' || e2.last_name as employee_2,
       p.project_name
FROM employee_projects ep1
JOIN employee_projects ep2 ON ep1.project_id = ep2.project_id
JOIN employees e1 ON ep1.employee_id = e1.employee_id
JOIN employees e2 ON ep2.employee_id = e2.employee_id
JOIN projects p ON ep1.project_id = p.project_id
WHERE e1.employee_id < e2.employee_id;


-- ============================================
-- LEVEL 6: SUBQUERIES
-- ============================================

-- Q34: Find employees who earn more than the company average salary
SELECT first_name, last_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Q35: Get the department with the highest total salary
SELECT department_id, SUM(salary) as total_salary
FROM employees
GROUP BY department_id
ORDER BY total_salary DESC
LIMIT 1;

-- Q36: Find customers who have placed orders with status 'pending'
SELECT * FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders WHERE status = 'pending'
);

-- Q37: Get products whose price is above the average price in their category
SELECT p.*
FROM products p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category = p.category
);

-- Q38: Find employees who have worked on more than 1 project
SELECT e.first_name, e.last_name, COUNT(ep.project_id) as project_count
FROM employees e
JOIN employee_projects ep ON e.employee_id = ep.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name
HAVING COUNT(ep.project_id) > 1;

-- Q39: Get the latest salary for each employee
SELECT e.first_name, e.last_name, sh.salary, sh.effective_date
FROM employees e
JOIN salaries_history sh ON e.employee_id = sh.employee_id
WHERE sh.effective_date = (
    SELECT MAX(sh2.effective_date)
    FROM salaries_history sh2
    WHERE sh2.employee_id = e.employee_id
);


-- ============================================
-- LEVEL 7: WINDOW FUNCTIONS
-- ============================================

-- Q40: Rank employees by salary within each department
SELECT first_name, last_name, department_id, salary,
       ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY salary DESC) as row_num,
       RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) as rank_num,
       DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) as dense_rank_num
FROM employees;

-- Q41: Get running total of order amounts by date
SELECT o.order_id, o.order_date,
       SUM(oi.quantity * oi.unit_price) as order_amount,
       SUM(SUM(oi.quantity * oi.unit_price)) OVER (ORDER BY o.order_date) as running_total
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date;

-- Q42: Find the salary difference between each employee and the next highest
SELECT first_name, last_name, salary,
       salary - LAG(salary, 1) OVER (ORDER BY salary DESC) as diff_from_next
FROM employees;

-- Q43: Get the top 2 highest-paid employees per department
SELECT * FROM (
    SELECT first_name, last_name, department_id, salary,
           ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY salary DESC) as rn
    FROM employees
) sub
WHERE rn <= 2;

-- Q44: Calculate the percentage of total budget each department uses
SELECT department_name, budget,
       ROUND(budget / SUM(budget) OVER () * 100, 2) as pct_of_total
FROM departments;

-- Q45: Find moving average of order amounts (3 orders)
SELECT order_id, order_date, order_amount,
       AVG(order_amount) OVER (ORDER BY order_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) as moving_avg
FROM (
    SELECT o.order_id, o.order_date,
           SUM(oi.quantity * oi.unit_price) as order_amount
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date
) sub;


-- ============================================
-- LEVEL 8: CTEs & ADVANCED
-- ============================================

-- Q46: Using a CTE, find employees who earn more than the average in their department
WITH dept_avg AS (
    SELECT department_id, AVG(salary) as avg_salary
    FROM employees
    GROUP BY department_id
)
SELECT e.first_name, e.last_name, e.salary, da.avg_salary
FROM employees e
JOIN dept_avg da ON e.department_id = da.department_id
WHERE e.salary > da.avg_salary;

-- Q47: Use a CTE to find the hierarchy of employees (manager -> reports)
WITH RECURSIVE emp_hierarchy AS (
    SELECT employee_id, first_name, last_name, manager_id, 1 as level
    FROM employees
    WHERE manager_id IS NULL
    UNION ALL
    SELECT e.employee_id, e.first_name, e.last_name, e.manager_id, eh.level + 1
    FROM employees e
    JOIN emp_hierarchy eh ON e.manager_id = eh.employee_id
)
SELECT * FROM emp_hierarchy ORDER BY level, last_name;

-- Q48: Create a pivot-style report showing order counts by status per month
SELECT
    DATE_TRUNC('month', order_date) as month,
    COUNT(CASE WHEN status = 'delivered' THEN 1 END) as delivered,
    COUNT(CASE WHEN status = 'shipped' THEN 1 END) as shipped,
    COUNT(CASE WHEN status = 'pending' THEN 1 END) as pending
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;

-- Q49: Find the month-over-month growth in total orders
WITH monthly_orders AS (
    SELECT DATE_TRUNC('month', order_date) as month,
           COUNT(*) as order_count
    FROM orders
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT month, order_count,
       LAG(order_count, 1) OVER (ORDER BY month) as prev_month,
       ROUND(
           (order_count - LAG(order_count, 1) OVER (ORDER BY month)) * 100.0 /
           NULLIF(LAG(order_count, 1) OVER (ORDER BY month), 0), 2
       ) as growth_pct
FROM monthly_orders;

-- Q50: Identify customers who haven't ordered in the last 90 days
SELECT * FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id FROM orders
    WHERE order_date >= CURRENT_DATE - INTERVAL '90 days'
);


-- ============================================
-- LEVEL 9: DATA MANIPULATION (DML)
-- ============================================

-- Q51: Insert a new employee record
INSERT INTO employees (first_name, last_name, email, phone, hire_date, job_title, department_id, manager_id, salary)
VALUES ('Alex', 'Turner', 'alex.turner@company.com', '555-0116', CURRENT_DATE, 'Data Analyst', 5, 11, 58000);

-- Q52: Update salary for all engineers by 10%
UPDATE employees
SET salary = salary * 1.10
WHERE job_title LIKE '%Engineer%';

-- Q53: Delete the inactive employee
DELETE FROM employees
WHERE is_active = FALSE;

-- Q54: Bulk insert multiple products
INSERT INTO products (product_name, category, price, stock_quantity, supplier) VALUES
('Webcam HD', 'Electronics', 79.99, 100, 'TechCorp'),
('Headset Pro', 'Electronics', 149.99, 75, 'AudioTech'),
('Whiteboard', 'Furniture', 199.99, 20, 'OfficeGoods');

-- Q55: Update order status for shipped orders older than 30 days
UPDATE orders
SET status = 'delivered'
WHERE status = 'shipped'
  AND shipped_date < CURRENT_DATE - INTERVAL '30 days';


-- ============================================
-- LEVEL 10: DML ADVANCED
-- ============================================

-- Q56: Insert a new employee and return the generated ID
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, salary)
VALUES ('Lisa', 'Ray', 'lisa.ray@company.com', CURRENT_DATE, 'Designer', 2, 62000)
RETURNING employee_id;

-- Q57: Update salaries and return both old and new values
UPDATE employees
SET salary = salary * 1.08
WHERE department_id = 1
RETURNING employee_id, first_name, last_name, salary as new_salary;

-- Q58: Delete inactive employees and return their names
DELETE FROM employees
WHERE is_active = FALSE
RETURNING first_name, last_name, job_title;

-- Q59: Upsert a product: insert if new, update price if exists
INSERT INTO products (product_name, category, price, stock_quantity, supplier)
VALUES ('Wireless Charger', 'Electronics', 59.99, 200, 'TechCorp')
ON CONFLICT (product_id)
DO UPDATE SET price = EXCLUDED.price, stock_quantity = EXCLUDED.stock_quantity;

-- Q60: Delete all orders for customers in 'USA' using DELETE with JOIN
DELETE FROM orders o
USING customers c
WHERE o.customer_id = c.customer_id
  AND c.country = 'USA';


-- ============================================
-- LEVEL 11: SCHEMA & OPTIMIZATION
-- ============================================

-- Q61: Create an index to speed up queries on orders(order_date)
CREATE INDEX idx_orders_date_idx ON orders(order_date);

-- Q62: Add a CHECK constraint to ensure salary > 0
ALTER TABLE employees
ADD CONSTRAINT chk_salary_positive CHECK (salary > 0);

-- Q63: Create a view that shows employee summary
CREATE VIEW v_employee_summary AS
SELECT e.employee_id, e.first_name, e.last_name, e.salary,
       d.department_name, e.hire_date
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id;

-- Q64: Use EXPLAIN to analyze a query's execution plan
EXPLAIN ANALYZE
SELECT e.first_name, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE e.salary > 70000;


-- ============================================
-- LEVEL 12: JSON & ADVANCED AGGREGATES
-- ============================================

-- Q65: Collect all employee names per department into an array
SELECT department_id,
       ARRAY_AGG(first_name || ' ' || last_name) as employee_names
FROM employees
GROUP BY department_id;

-- Q66: Concatenate all product names per category separated by comma
SELECT category,
       STRING_AGG(product_name, ', ' ORDER BY product_name) as product_list
FROM products
GROUP BY category;

-- Q67: Check if all employees in a department are active
SELECT department_id,
       BOOL_AND(is_active) as all_active
FROM employees
GROUP BY department_id;

-- Q68: Find the median salary across the company
SELECT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary) as median_salary
FROM employees;

-- Q69: For each employee, show the higher of (their salary, department average)
SELECT first_name, last_name, salary,
       GREATEST(salary, AVG(salary) OVER (PARTITION BY department_id)) as higher_value
FROM employees;


-- ============================================
-- LEVEL 13: SCHEMA, PROCEDURES & SECURITY
-- ============================================

-- Q70: Create a foreign key on employee_projects with ON DELETE CASCADE
ALTER TABLE employee_projects
ADD CONSTRAINT fk_emp_proj_employee
FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
ON DELETE CASCADE;

-- Q71: Create a function that calculates bonus based on salary tier
CREATE FUNCTION calc_bonus(p_emp_id INT) RETURNS NUMERIC AS $$
DECLARE
    v_salary NUMERIC;
    v_bonus NUMERIC;
BEGIN
    SELECT salary INTO v_salary FROM employees WHERE employee_id = p_emp_id;

    IF v_salary > 80000 THEN
        v_bonus := v_salary * 0.15;
    ELSIF v_salary > 50000 THEN
        v_bonus := v_salary * 0.10;
    ELSE
        v_bonus := v_salary * 0.05;
    END IF;

    RETURN v_bonus;
END;
$$ LANGUAGE plpgsql;

-- Q72: Create a procedure that bulk raises salary for a department
CREATE PROCEDURE raise_dept_salary(p_dept_id INT, p_pct NUMERIC) AS $$
BEGIN
    UPDATE employees
    SET salary = salary * (1 + p_pct / 100)
    WHERE department_id = p_dept_id;

    RAISE NOTICE 'Updated salaries for department % by %', p_dept_id, p_pct;
END;
$$ LANGUAGE plpgsql;

-- Q73: Enable RLS on employees and create a policy for department isolation
ALTER TABLE employees ENABLE ROW LEVEL SECURITY;

CREATE POLICY dept_isolation ON employees
    FOR SELECT
    USING (department_id = current_setting('app.current_dept')::int);

-- Q74: Grant SELECT permission on employees to readonly_user
GRANT SELECT ON employees TO readonly_user;


-- ============================================
-- BONUS: REAL INTERVIEW CHALLENGES
-- ============================================

-- Q75: Find the top 3 products by total revenue
SELECT p.product_name,
       SUM(oi.quantity * oi.unit_price * (1 - oi.discount)) as total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC
LIMIT 3;

-- Q76: Find departments where average salary is higher than company average
SELECT d.department_name, ROUND(AVG(e.salary), 2) as dept_avg_salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) > (SELECT AVG(salary) FROM employees);

-- Q77: Calculate each employee's salary as percentage of department total
SELECT first_name, last_name, department_id, salary,
       ROUND(salary / SUM(salary) OVER (PARTITION BY department_id) * 100, 2) as pct_of_dept
FROM employees;

-- Q78: Find most popular product by order count for each country
WITH product_orders AS (
    SELECT c.country, p.product_name, COUNT(*) as order_count,
           ROW_NUMBER() OVER (PARTITION BY c.country ORDER BY COUNT(*) DESC) as rn
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY c.country, p.product_name
)
SELECT country, product_name, order_count
FROM product_orders
WHERE rn = 1;

-- Q79: Calculate employee tenure in years and months
SELECT first_name, last_name, hire_date,
       EXTRACT(YEAR FROM AGE(CURRENT_DATE, hire_date)) as years,
       EXTRACT(MONTH FROM AGE(CURRENT_DATE, hire_date)) as months
FROM employees;

-- Q80: Detect duplicate emails in customers table
SELECT email, COUNT(*) as occurrences
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;
