-- ============================================
-- SQL INTERVIEW QUESTIONS - PRACTICE SET
-- Database: sql_practice
-- Order: Easy → Hard, Common → Less Common
-- ============================================
\c sql_practice;

-- ============================================
-- LEVEL 1: BASIC QUERIES
-- ============================================

-- Q1: Select all employees with their first and last name
-- Concept: SELECT, FROM
-- Write your query here:

-- Q2: Get all departments with their locations
-- Concept: SELECT specific columns
-- Write your query here:

-- Q3: Find all active employees
-- Concept: WHERE clause
-- Write your query here:

-- Q4: Get employees hired after 2021-01-01
-- Concept: WHERE with date comparison
-- Write your query here:

-- Q5: Find all products that cost more than $100
-- Concept: WHERE with numeric comparison
-- Write your query here:

-- Q6: Get all unique job titles
-- Concept: DISTINCT
-- Write your query here:

-- Q7: Find employees whose name starts with 'J'
-- Concept: LIKE operator
-- Write your query here:

-- Q8: Get all orders that are pending
-- Concept: WHERE with string comparison
-- Write your query here:


-- ============================================
-- LEVEL 2: SORTING & LIMITING
-- ============================================

-- Q9: Get top 5 highest paid employees
-- Concept: ORDER BY, LIMIT
-- Write your query here:

-- Q10: Get the 3 most recent orders
-- Concept: ORDER BY DESC, LIMIT
-- Write your query here:

-- Q11: Get employees sorted by salary (highest first), then by last name
-- Concept: Multiple ORDER BY columns
-- Write your query here:

-- Q12: Get the bottom 3 cheapest products
-- Concept: ORDER BY ASC, LIMIT
-- Write your query here:


-- ============================================
-- LEVEL 3: PATTERN & NULL HANDLING
-- ============================================

-- Q13: Find employees whose job title contains 'engineer' (case-insensitive)
-- Concept: ILIKE
-- Write your query here:

-- Q14: Find products with price between 50 and 200
-- Concept: BETWEEN
-- Write your query here:

-- Q15: Find employees without a phone number
-- Concept: IS NULL
-- Write your query here:

-- Q16: Find employees who have a commission
-- Concept: IS NOT NULL
-- Write your query here:

-- Q17: Find employees whose job title does NOT contain 'Manager'
-- Concept: NOT LIKE
-- Write your query here:


-- ============================================
-- LEVEL 4: AGGREGATION & GROUPING
-- ============================================

-- Q18: Count the number of employees in each department
-- Concept: COUNT, GROUP BY
-- Write your query here:

-- Q19: Get the average salary per department
-- Concept: AVG, GROUP BY
-- Write your query here:

-- Q20: Find the total budget of all projects per department
-- Concept: SUM, GROUP BY
-- Write your query here:

-- Q21: Get the maximum and minimum salary in the company
-- Concept: MAX, MIN
-- Write your query here:

-- Q22: Count how many orders each customer has placed
-- Concept: COUNT, GROUP BY, JOIN
-- Write your query here:

-- Q23: Find departments with more than 2 employees
-- Concept: HAVING clause
-- Write your query here:

-- Q24: Get total revenue (quantity * unit_price) per product category
-- Concept: SUM with calculation, GROUP BY
-- Write your query here:

-- Q25: Find the average order value per customer
-- Concept: AVG with JOIN, GROUP BY
-- Write your query here:


-- ============================================
-- LEVEL 5: JOINS
-- ============================================

-- Q26: Get all employees with their department names
-- Concept: INNER JOIN
-- Write your query here:

-- Q27: List all employees including those without a department
-- Concept: LEFT JOIN
-- Write your query here:

-- Q28: Get all orders with customer names and employee names
-- Concept: Multiple JOINs
-- Write your query here:

-- Q29: Find products that have never been ordered
-- Concept: LEFT JOIN + WHERE NULL
-- Write your query here:

-- Q30: Get employees who work on the 'Website Redesign' project
-- Concept: JOIN through multiple tables
-- Write your query here:

-- Q31: List all projects with the number of employees working on them
-- Concept: LEFT JOIN + COUNT
-- Write your query here:

-- Q32: Find employees who earn more than their manager
-- Concept: Self JOIN
-- Write your query here:

-- Q33: Get pairs of employees who work on the same project
-- Concept: Self JOIN
-- Write your query here:


-- ============================================
-- LEVEL 6: SUBQUERIES
-- ============================================

-- Q34: Find employees who earn more than the company average salary
-- Concept: Subquery in WHERE
-- Write your query here:

-- Q35: Get the department with the highest total salary
-- Concept: Subquery with aggregation
-- Write your query here:

-- Q36: Find customers who have placed orders with status 'pending'
-- Concept: Subquery with IN
-- Write your query here:

-- Q37: Get products whose price is above the average price in their category
-- Concept: Correlated subquery
-- Write your query here:

-- Q38: Find employees who have worked on more than 1 project
-- Concept: Subquery with HAVING
-- Write your query here:

-- Q39: Get the latest salary for each employee
-- Concept: Subquery with MAX
-- Write your query here:


-- ============================================
-- LEVEL 7: WINDOW FUNCTIONS (Popular in interviews!)
-- ============================================

-- Q40: Rank employees by salary within each department
-- Concept: ROW_NUMBER(), RANK(), DENSE_RANK()
-- Write your query here:

-- Q41: Get running total of order amounts by date
-- Concept: SUM() OVER (ORDER BY)
-- Write your query here:

-- Q42: Find the salary difference between each employee and the next highest
-- Concept: LEAD() or LAG()
-- Write your query here:

-- Q43: Get the top 2 highest-paid employees per department
-- Concept: ROW_NUMBER() with PARTITION BY
-- Write your query here:

-- Q44: Calculate the percentage of total budget each department uses
-- Concept: SUM() OVER () for total, division
-- Write your query here:

-- Q45: Find moving average of order amounts (3 orders)
-- Concept: AVG() OVER (ROWS BETWEEN)
-- Write your query here:


-- ============================================
-- LEVEL 8: CTEs & ADVANCED
-- ============================================

-- Q46: Using a CTE, find employees who earn more than the average in their department
-- Concept: Common Table Expression (CTE)
-- Write your query here:

-- Q47: Use a CTE to find the hierarchy of employees (manager -> reports)
-- Concept: Recursive CTE
-- Write your query here:

-- Q48: Create a pivot-style report showing order counts by status per month
-- Concept: CASE WHEN with aggregation
-- Write your query here:

-- Q49: Find the month-over-month growth in total orders
-- Concept: LAG() with CTE
-- Write your query here:

-- Q50: Identify customers who haven't ordered in the last 90 days
-- Concept: DATE arithmetic, subquery
-- Write your query here:


-- ============================================
-- LEVEL 9: DATA MANIPULATION (DML)
-- ============================================

-- Q51: Insert a new employee record
-- Concept: INSERT
-- Write your query here:

-- Q52: Update salary for all engineers by 10%
-- Concept: UPDATE
-- Write your query here:

-- Q53: Delete the inactive employee
-- Concept: DELETE
-- Write your query here:

-- Q54: Bulk insert multiple products
-- Concept: INSERT multiple rows
-- Write your query here:

-- Q55: Update order status for shipped orders older than 30 days
-- Concept: UPDATE with subquery/JOIN
-- Write your query here:


-- ============================================
-- LEVEL 10: DML ADVANCED
-- ============================================

-- Q56: Insert a new employee and return the generated ID
-- Concept: INSERT ... RETURNING
-- Write your query here:

-- Q57: Update salaries and return both old and new values
-- Concept: UPDATE ... RETURNING
-- Write your query here:

-- Q58: Delete inactive employees and return their names
-- Concept: DELETE ... RETURNING
-- Write your query here:

-- Q59: Upsert a product: insert if new, update price if exists
-- Concept: ON CONFLICT DO UPDATE
-- Write your query here:

-- Q60: Delete all orders for customers in 'USA' using DELETE with JOIN
-- Concept: DELETE ... USING
-- Write your query here:


-- ============================================
-- LEVEL 11: SCHEMA & OPTIMIZATION
-- ============================================

-- Q61: Create an index to speed up queries on orders(order_date)
-- Concept: CREATE INDEX
-- Write your query here:

-- Q62: Add a CHECK constraint to ensure salary > 0
-- Concept: ALTER TABLE, ADD CONSTRAINT
-- Write your query here:

-- Q63: Create a view that shows employee summary (name, dept, salary)
-- Concept: CREATE VIEW
-- Write your query here:

-- Q64: Use EXPLAIN to analyze a query's execution plan
-- Concept: EXPLAIN ANALYZE
-- Write your query here:


-- ============================================
-- LEVEL 12: JSON & ADVANCED AGGREGATES
-- ============================================

-- Q65: Collect all employee names per department into an array
-- Concept: ARRAY_AGG
-- Write your query here:

-- Q66: Concatenate all product names per category separated by comma
-- Concept: STRING_AGG
-- Write your query here:

-- Q67: Check if all employees in a department are active
-- Concept: BOOL_AND
-- Write your query here:

-- Q68: Find the median salary across the company
-- Concept: PERCENTILE_CONT
-- Write your query here:

-- Q69: For each employee, show the higher of (their salary, department average)
-- Concept: GREATEST with window function
-- Write your query here:


-- ============================================
-- LEVEL 13: SCHEMA, PROCEDURES & SECURITY
-- ============================================

-- Q70: Create a foreign key on employee_projects with ON DELETE CASCADE
-- Concept: ALTER TABLE ADD CONSTRAINT
-- Write your query here:

-- Q71: Create a function that calculates bonus based on salary tier
-- Concept: CREATE FUNCTION
-- Write your query here:

-- Q72: Create a procedure that bulk raises salary for a department
-- Concept: CREATE PROCEDURE
-- Write your query here:

-- Q73: Enable RLS on employees and create a policy for department isolation
-- Concept: ENABLE ROW LEVEL SECURITY, CREATE POLICY
-- Write your query here:

-- Q74: Grant SELECT permission on employees to readonly_user
-- Concept: GRANT
-- Write your query here:


-- ============================================
-- BONUS: REAL INTERVIEW CHALLENGES
-- ============================================

-- Q75: Find the top 3 products by total revenue (quantity * price * (1 - discount))
-- Concept: Complex calculation, JOIN, aggregation, ORDER BY
-- Write your query here:

-- Q76: Find departments where the average salary is higher than the company average
-- Concept: HAVING with subquery
-- Write your query here:

-- Q77: Create a report showing each employee's salary as a percentage of their department's total
-- Concept: Window function with SUM() OVER (PARTITION BY)
-- Write your query here:

-- Q78: Find the most popular product (by order count) for each country
-- Concept: Window function, multiple JOINs
-- Write your query here:

-- Q79: Calculate employee tenure in years and months
-- Concept: AGE() function, EXTRACT()
-- Write your query here:

-- Q80: Design a query to detect duplicate emails in customers table
-- Concept: GROUP BY with HAVING COUNT > 1
-- Write your query here:
