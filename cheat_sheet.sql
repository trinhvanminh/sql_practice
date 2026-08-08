-- ============================================
-- SQL CHEAT SHEET FOR INTERVIEWS
-- Order: Easy → Hard, Common → Less Common
-- ============================================

-- ============================================
-- 1. BASIC SYNTAX
-- ============================================
SELECT DISTINCT column1       -- Unique values only
SELECT column1, column2      -- What to select
FROM table_name              -- From where
WHERE condition              -- Filter rows
GROUP BY column              -- Group rows
HAVING condition             -- Filter groups
ORDER BY column ASC/DESC     -- Sort results
LIMIT n OFFSET m;            -- Pagination (skip m rows, return n)

-- ============================================
-- 2. COMPARISON & PATTERN OPERATORS
-- ============================================
-- Equality & inequality
col = 10                     -- Equal
col <> 10                    -- Not equal (standard SQL)
col != 10                    -- Not equal (non-standard, but widely supported)
col < 10 / col > 10          -- Less / greater than
col <= 10 / col >= 10        -- Less/greater than or equal

-- LIKE: pattern matching (% = any chars, _ = single char)
col LIKE '%pattern%'         -- Contains 'pattern'
col LIKE 'A%'                -- Starts with A
col LIKE '%_B%'              -- Second char is B
col NOT LIKE '%pattern%'     -- Does not match pattern

-- ILIKE: case-insensitive pattern matching (PostgreSQL)
col ILIKE '%hello%'          -- Matches 'Hello', 'HELLO', 'hello', etc.

-- Regular expressions (PostgreSQL)
col ~ '^\d+$'                -- Matches regex (case-sensitive)
col ~* 'pattern'             -- Matches regex (case-insensitive)
col !~ 'pattern'             -- Does NOT match regex

-- BETWEEN: range filter (inclusive on both ends)
col BETWEEN 10 AND 20        -- Same as col >= 10 AND col <= 20
col NOT BETWEEN 10 AND 20    -- Outside the range

-- IN: match against a list
col IN (1, 2, 3)             -- Same as col = 1 OR col = 2 OR col = 3
col NOT IN (1, 2, 3)         -- Not in the list
col IN (SELECT id FROM ...)  -- Subquery in IN

-- IS NULL / IS NOT NULL
col IS NULL                  -- Check for NULL
col IS NOT NULL              -- Check for non-NULL
col IS DISTINCT FROM other   -- NULL-safe equality (treats NULL as equal to NULL)

-- ============================================
-- 3. LOGICAL OPERATORS
-- ============================================
condition1 AND condition2    -- Both must be true
condition1 OR condition2     -- Either can be true
NOT condition                -- Negate a condition

-- ANY / ALL: compare with subquery results
col > ANY (SELECT ...)       -- Greater than at least one
col > ALL (SELECT ...)       -- Greater than all (i.e., greater than the max)
col = ANY (SELECT ...)       -- Same as IN
col <> ALL (SELECT ...)      -- Different from all (i.e., not in the set)

-- ============================================
-- 4. AGGREGATE FUNCTIONS
-- ============================================
-- Basic
COUNT(*)          -- Count rows
COUNT(DISTINCT x) -- Count unique values
SUM(x)            -- Sum values
AVG(x)            -- Average value
MIN(x)            -- Minimum value
MAX(x)            -- Maximum value

-- Collect into structures
ARRAY_AGG(col)                  -- Collect values into array (PostgreSQL)
ARRAY_AGG(DISTINCT col)         -- Collect unique values into array
STRING_AGG(col, ',')            -- Concatenate values with separator
STRING_AGG(col, ',' ORDER BY col) -- Concatenate with ordering

-- Boolean
BOOL_AND(col)                   -- True if ALL rows are true
BOOL_OR(col)                    -- True if ANY row is true

-- Statistical
STDDEV(col)                     -- Standard deviation
VARIANCE(col)                   -- Variance
PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY col)  -- Median (continuous)
PERCENTILE_DISC(0.5) WITHIN GROUP (ORDER BY col)  -- Median (discrete)

-- ============================================
-- 5. GROUP BY RULE
-- ============================================
-- Every column in SELECT must either:
--   1. Be in the GROUP BY clause, OR
--   2. Be inside an aggregate function

-- WRONG: first_name not in GROUP BY
-- SELECT department_id, first_name, COUNT(*) FROM employees GROUP BY department_id;

-- CORRECT: add first_name to GROUP BY
SELECT department_id, first_name, COUNT(*)
FROM employees GROUP BY department_id, first_name;

-- CORRECT: only grouped + aggregated columns
SELECT department_id, COUNT(*), AVG(salary)
FROM employees GROUP BY department_id;

-- Searching for aggregate functions:
-- In psql: \da          (list all aggregates)
-- In psql: \h AGGREGATE (help on aggregates)
-- Or search by category: counting, summing, averaging, array, string, boolean, statistical

-- ============================================
-- 6. JOINS
-- ============================================
-- INNER JOIN: Only matching rows from both tables
SELECT * FROM A INNER JOIN B ON A.id = B.a_id;

-- LEFT JOIN: All rows from A + matching from B
SELECT * FROM A LEFT JOIN B ON A.id = B.a_id;

-- RIGHT JOIN: All rows from B + matching from A
SELECT * FROM A RIGHT JOIN B ON A.id = B.a_id;

-- FULL OUTER JOIN: All rows from both tables
SELECT * FROM A FULL OUTER JOIN B ON A.id = B.a_id;

-- CROSS JOIN: Cartesian product (all combinations)
SELECT * FROM A CROSS JOIN B;

-- Self JOIN: Table joined with itself
SELECT e.name, m.name as manager
FROM employees e
JOIN employees m ON e.manager_id = m.id;

-- ============================================
-- 7. SET OPERATIONS
-- ============================================
SELECT col FROM table1
UNION                         -- Combine results, remove duplicates
SELECT col FROM table2;

SELECT col FROM table1
UNION ALL                     -- Combine results, keep duplicates
SELECT col FROM table2;

SELECT col FROM table1
INTERSECT                     -- Only rows that appear in both
SELECT col FROM table2;

SELECT col FROM table1
EXCEPT                        -- Rows in table1 but NOT in table2
SELECT col FROM table2;

-- ============================================
-- 8. CASE EXPRESSION
-- ============================================
-- Simple CASE
CASE column
    WHEN value1 THEN result1
    WHEN value2 THEN result2
    ELSE default
END

-- Searched CASE (more flexible)
CASE
    WHEN column > 100 THEN 'high'
    WHEN column > 50  THEN 'medium'
    ELSE 'low'
END

-- ============================================
-- 9. SUBQUERIES
-- ============================================
-- In WHERE clause
SELECT * FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);

-- In FROM clause (derived table)
SELECT * FROM (SELECT dept, AVG(salary) as avg_sal FROM employees GROUP BY dept) sub;

-- Correlated subquery (references outer query)
SELECT * FROM products p
WHERE price > (SELECT AVG(price) FROM products WHERE category = p.category);

-- ============================================
-- 10. WINDOW FUNCTIONS
-- ============================================
-- Row numbering
ROW_NUMBER() OVER (PARTITION BY dept ORDER BY salary DESC)
RANK() OVER (...)           -- Gaps in ranking 1, 2, 2, 4
DENSE_RANK() OVER (...)     -- No gaps in ranking 1, 2, 2, 3

-- Running totals / aggregations
SUM(x) OVER (ORDER BY date)
AVG(x) OVER (PARTITION BY dept ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)

-- Access previous/next rows
LAG(x, 1) OVER (ORDER BY date)   -- Previous row value
LEAD(x, 1) OVER (ORDER BY date)  -- Next row value

-- First/last in partition
FIRST_VALUE(x) OVER (PARTITION BY dept ORDER BY salary DESC)
LAST_VALUE(x) OVER (...)

-- AGGREGATE vs WINDOW: where to use (verify for your DB)
-- Aggregate (COUNT, SUM, AVG, MIN, MAX):
--   ✓ SELECT with GROUP BY
--   ✓ HAVING
--   ✓ WHERE (as subquery only)
--   ✗ WHERE (directly)
--
-- Window (ROW_NUMBER, RANK, LAG, SUM() OVER, etc.):
--   ✓ SELECT (without GROUP BY)
--   ✓ ORDER BY (some DBs)
--   ✗ WHERE (directly)
--   ✗ GROUP BY
--
-- Key: Aggregate collapses rows, Window keeps all rows

-- ============================================
-- 11. CTEs (Common Table Expressions)
-- ============================================
WITH cte_name AS (
    SELECT ... FROM ...
)
SELECT * FROM cte_name;

-- Recursive CTE
WITH RECURSIVE cte AS (
    SELECT id, name, manager_id, 1 as level
    FROM employees WHERE manager_id IS NULL
    UNION ALL
    SELECT e.id, e.name, e.manager_id, c.level + 1
    FROM employees e JOIN cte c ON e.manager_id = c.id
)
SELECT * FROM cte;

-- ============================================
-- 12. DATE FUNCTIONS (PostgreSQL)
-- ============================================
CURRENT_DATE                    -- Today's date
CURRENT_TIMESTAMP               -- Now (date + time)
NOW()                           -- Same as CURRENT_TIMESTAMP
DATE_TRUNC('month', date)       -- Truncate to month (also: 'year', 'week', 'day', 'hour')
DATE_TRUNC('hour', timestamp)   -- Truncate to hour
EXTRACT(YEAR FROM date)         -- Get component (YEAR, MONTH, DAY, DOW, DOY, EPOCH, etc.)
EXTRACT(DOW FROM date)          -- Day of week (0=Sunday .. 6=Saturday)
EXTRACT(EPOCH FROM timestamp)   -- Unix epoch (seconds since 1970)
DATE_PART('month', date)        -- Extract part as numeric
AGE(date1, date2)               -- Interval between dates
AGE(timestamp)                  -- Age from now
date + INTERVAL '30 days'       -- Add 30 days
date - INTERVAL '7 days'        -- Subtract 7 days
date - date2                    -- Subtract dates (returns interval)
TO_CHAR(date, 'YYYY-MM-DD')     -- Format date as string
TO_DATE('2024-01-01', 'YYYY-MM-DD')  -- Parse string to date
TO_TIMESTAMP('...', '...')      -- Parse string to timestamp

-- ============================================
-- 13. STRING FUNCTIONS
-- ============================================
CONCAT(a, b)                    -- Concatenate strings (ignores NULL)
CONCAT_WS(',', a, b)            -- Concatenate with separator
LENGTH(s) / CHAR_LENGTH(s)      -- String length
UPPER(s) / LOWER(s)             -- Case conversion
INITCAP(s)                      -- Capitalize first letter of each word (PostgreSQL)
TRIM(s) / LTRIM(s) / RTRIM(s)   -- Remove whitespace (both/left/right)
REPEAT(s, n)                    -- Repeat string n times
REVERSE(s)                      -- Reverse a string
LEFT(s, n)                      -- First n characters
RIGHT(s, n)                     -- Last n characters
SUBSTRING(s, start, length)     -- Extract substring
POSITION('x' IN s)              -- Find position of substring
STRPOS(s, 'x')                  -- Same as POSITION
REPLACE(s, 'old', 'new')        -- Replace all occurrences
SPLIT_PART(s, ',', n)           -- Split string by delimiter, return nth part
LPAD(s, width, pad)             -- Pad left to width
RPAD(s, width, pad)             -- Pad right to width
TRANSLATE(s, 'abc', 'xyz')      -- Translate chars (a->x, b->y, c->z)
COALESCE(a, b, c)               -- First non-NULL value
NULLIF(a, b)                    -- Returns NULL if a = b, else a
CAST(x AS type)                 -- Type conversion
x::type                         -- Shorthand cast (PostgreSQL: '123'::int)

-- ============================================
-- 14. NUMERIC FUNCTIONS
-- ============================================
ROUND(x, n)                     -- Round to n decimal places
TRUNC(x, n)                     -- Truncate (no rounding) to n decimal places
CEIL(x) / CEILING(x)            -- Round up to nearest integer
FLOOR(x)                        -- Round down to nearest integer
ABS(x)                          -- Absolute value
MOD(a, b)                       -- Modulus (remainder)
POWER(a, b)                     -- a raised to power b
SQRT(x)                         -- Square root
SIGN(x)                         -- Returns -1, 0, or 1
GREATEST(a, b, c)               -- Largest value among arguments
LEAST(a, b, c)                  -- Smallest value among arguments
RANDOM()                        -- Random float 0 <= x < 1
FLOOR(RANDOM() * 100)           -- Random integer 0-99
GENERATE_SERIES(1, 10)          -- Numbers 1 to 10 (PostgreSQL)
GENERATE_SERIES('2024-01-01'::date, '2024-01-10'::date, '1 day')

-- ============================================
-- 15. COMMON PATTERNS
-- ============================================

-- Find duplicates
SELECT col, COUNT(*) FROM table GROUP BY col HAVING COUNT(*) > 1;

-- Get first/last per group
SELECT * FROM (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY group_col ORDER BY date DESC) as rn
    FROM table
) sub WHERE rn = 1;

-- Pivot with CASE
SELECT id,
    COUNT(CASE WHEN status = 'A' THEN 1 END) as count_a,
    COUNT(CASE WHEN status = 'B' THEN 1 END) as count_b
FROM table GROUP BY id;

-- Null handling
COALESCE(column, default_value)
CASE WHEN column IS NULL THEN 'default' ELSE column END

-- Existence check
SELECT * FROM A WHERE EXISTS (SELECT 1 FROM B WHERE B.a_id = A.id);
SELECT * FROM A WHERE NOT EXISTS (SELECT 1 FROM B WHERE B.a_id = A.id);

-- Conditional aggregation (FILTER)
SELECT dept,
    COUNT(*) FILTER (WHERE salary > 50000) AS high_earners,
    AVG(salary) FILTER (WHERE status = 'active') AS avg_active_salary
FROM employees GROUP BY dept;

-- Top N per group (alternative with qualify / window)
SELECT * FROM (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY dept ORDER BY salary DESC) AS rn
    FROM employees
) sub WHERE rn <= 3;

-- Running total with window
SELECT *, SUM(amount) OVER (ORDER BY created_at) AS running_total FROM orders;

-- Moving average
SELECT *, AVG(salary) OVER (ORDER BY hire_date ROWS BETWEEN 2 PRECEDING AND 2 FOLLOWING) AS moving_avg
FROM employees;

-- ============================================
-- 16. DDL (Data Definition Language)
-- ============================================
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(id)
        ON DELETE CASCADE          -- xóa department → xóa employee
        ON UPDATE CASCADE,         -- đổi id department → update employee
    salary NUMERIC(10,2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ON DELETE / ON UPDATE actions:
-- CASCADE      : cascade the change (delete/update child rows)
-- SET NULL     : set foreign key to NULL
-- SET DEFAULT  : set foreign key to default value
-- RESTRICT     : block the delete/update if child rows exist
-- NO ACTION    : same as RESTRICT but checked at end of transaction

ALTER TABLE employees ADD COLUMN phone VARCHAR(20);
ALTER TABLE employees DROP COLUMN phone;
ALTER TABLE employees RENAME COLUMN name TO full_name;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE employees ADD CONSTRAINT unique_email UNIQUE (email);

DROP TABLE IF EXISTS employees;
TRUNCATE TABLE employees;              -- Delete all rows, reset sequences

CREATE INDEX idx_employees_dept ON employees(dept_id);
CREATE UNIQUE INDEX idx_email ON employees(email);
DROP INDEX idx_employees_dept;

-- ============================================
-- 17. DML (Data Manipulation Language)
-- ============================================
-- INSERT
INSERT INTO employees (name, email, dept_id, salary)
VALUES ('Alice', 'alice@co.com', 1, 75000);

INSERT INTO employees (name, email, dept_id, salary)
SELECT name, email, dept_id, salary FROM old_employees;

-- UPDATE
UPDATE employees SET salary = salary * 1.10 WHERE dept_id = 1;

-- DELETE
DELETE FROM employees WHERE id = 5;

-- UPSERT (PostgreSQL: INSERT ... ON CONFLICT)
INSERT INTO employees (id, name, email)
VALUES (1, 'Alice', 'alice@co.com')
ON CONFLICT (id)
DO UPDATE SET name = EXCLUDED.name, email = EXCLUDED.email;

INSERT INTO employees (id, name, email)
VALUES (1, 'Alice', 'alice@co.com')
ON CONFLICT (id)
DO NOTHING;

-- DELETE with JOIN (PostgreSQL)
DELETE FROM employees e USING departments d
WHERE e.dept_id = d.id AND d.name = 'Sales';

-- UPDATE with FROM (PostgreSQL)
UPDATE employees e
SET salary = e.salary + b.bonus
FROM bonuses b
WHERE e.id = b.employee_id;

-- RETURNING: get affected rows back (PostgreSQL)
INSERT INTO employees (name, email, dept_id, salary)
VALUES ('Alice', 'alice@co.com', 1, 75000)
RETURNING employee_id, name;

UPDATE employees SET salary = salary * 1.10
WHERE dept_id = 1
RETURNING employee_id, salary, salary * 0.10 AS raise_amount;

DELETE FROM employees WHERE is_active = FALSE
RETURNING *;

-- ============================================
-- 18. TRANSACTIONS
-- ============================================
BEGIN;
UPDATE accounts SET balance = balance - 100 WHERE id = 1;
UPDATE accounts SET balance = balance + 100 WHERE id = 2;
COMMIT;

BEGIN;
UPDATE accounts SET balance = balance - 100 WHERE id = 1;
ROLLBACK;   -- Undo everything

SAVEPOINT sp1;
UPDATE accounts SET balance = balance - 50 WHERE id = 1;
ROLLBACK TO sp1;    -- Undo only the last statement

-- ============================================
-- 19. VIEWS
-- ============================================
CREATE VIEW active_employees AS
SELECT * FROM employees WHERE status = 'active';

CREATE OR REPLACE VIEW active_employees AS
SELECT * FROM employees WHERE status = 'active';

DROP VIEW IF EXISTS active_employees;

-- ============================================
-- 20. QUERY EXECUTION ORDER

-- ============================================
-- FROM / JOIN → WHERE → GROUP BY → HAVING → SELECT → DISTINCT → ORDER BY → LIMIT/OFFSET
--
-- This means:
--   - You can't use column aliases from SELECT in WHERE
--   - You can't use column aliases from SELECT in HAVING (HAVING runs before SELECT)
--   - You CAN use aliases in ORDER BY (runs after SELECT)
--   - Window functions are calculated AFTER GROUP BY (but exist in SELECT)

-- ============================================
-- 21. PERFORMANCE TIPS
-- ============================================
EXPLAIN ANALYZE SELECT * FROM employees WHERE dept_id = 1;
-- EXPLAIN: show the query plan
-- EXPLAIN ANALYZE: actually run it and show timing

-- Use indexes on columns in WHERE, JOIN ON, ORDER BY
-- Avoid SELECT * in production (only select what you need)
-- Use LIMIT to cap large result sets
-- Beware of N+1 queries: prefer JOINs over correlated subqueries when possible

-- ============================================
-- 22. JSON FUNCTIONS (PostgreSQL)
-- ============================================
-- Create JSON
'{"name": "John", "age": 30}'::jsonb              -- parse string to jsonb
jsonb_build_object('id', 1, 'name', 'John')       -- build object
jsonb_build_array(1, 2, 3)                         -- build array
'{"a": 1}'::jsonb || '{"b": 2}'::jsonb            -- merge objects

-- Extract values
col::jsonb -> 'name'                               -- get value (returns jsonb)
col::jsonb ->> 'name'                              -- get value as text
col::jsonb #> '{address,city}'                     -- nested access (returns jsonb)
col::jsonb #>> '{address,city}'                    -- nested access (returns text)
col::jsonb @? '$.tags[*] ? (@ == "urgent")'        -- JSONPath query

-- Check existence
col::jsonb ? 'name'                                -- key exists?
col::jsonb ?| ARRAY['name','age']                  -- any key exists?
col::jsonb ?& ARRAY['name','age']                  -- all keys exist?

-- Containment
col::jsonb @> '{"status": "active"}'::jsonb        -- contains?
col::jsonb <@ '{"a": 1, "b": 2}'::jsonb            -- is contained by?

-- Modify
col::jsonb - 'name'                                -- remove key
col::jsonb - ARRAY['name','age']                   -- remove multiple keys
col::jsonb || '{"age": 31}'::jsonb                 -- merge/overwrite
jsonb_set(col::jsonb, '{age}', '31')               -- set nested value

-- Arrays
jsonb_array_length(col)                            -- array length
jsonb_array_elements(col::jsonb)                   -- expand array to rows
jsonb_array_elements_text(col::jsonb)              -- expand text array to rows

-- Type check
jsonb_typeof(col)                                  -- 'object', 'array', 'string', etc.

-- ============================================
-- 23. STORED PROCEDURES & FUNCTIONS (PL/pgSQL)
-- ============================================
-- FUNCTION: returns a value
CREATE FUNCTION get_salary(p_emp_id INT) RETURNS NUMERIC AS $$
DECLARE
    v_salary NUMERIC;
BEGIN
    SELECT salary INTO v_salary FROM employees WHERE employee_id = p_emp_id;
    RETURN v_salary;
END;
$$ LANGUAGE plpgsql;

-- PROCEDURE: performs actions, no return value
CREATE PROCEDURE raise_salary(p_dept_id INT, p_pct NUMERIC) AS $$
BEGIN
    UPDATE employees SET salary = salary * (1 + p_pct / 100)
    WHERE department_id = p_dept_id;
END;
$$ LANGUAGE plpgsql;

-- Call
SELECT get_salary(1);
CALL raise_salary(1, 10);

-- Variables & control flow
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

-- Loops
CREATE FUNCTION sum_to(n INT) RETURNS INT AS $$
DECLARE
    v_sum INT := 0;
BEGIN
    FOR i IN 1..n LOOP
        v_sum := v_sum + i;
    END LOOP;
    RETURN v_sum;
END;
$$ LANGUAGE plpgsql;

-- Cursor loop
CREATE FUNCTION process_employees() RETURNS void AS $$
DECLARE
    rec RECORD;
BEGIN
    FOR rec IN SELECT employee_id, salary FROM employees LOOP
        UPDATE employees
        SET salary = rec.salary * 1.05
        WHERE employee_id = rec.employee_id;
    END LOOP;
END;
$$ LANGUAGE plpgsql;

-- Drop
DROP FUNCTION IF EXISTS get_salary(INT);
DROP PROCEDURE IF EXISTS raise_salary(INT, NUMERIC);

-- ============================================
-- 24. ROW LEVEL SECURITY (RLS)
-- ============================================
-- Enable RLS on a table
ALTER TABLE employees ENABLE ROW LEVEL SECURITY;

-- Policy: users only see employees in their department
CREATE POLICY same_dept ON employees
    FOR SELECT
    USING (department_id = current_setting('app.current_dept')::int);

-- Policy: users can only update their own record
CREATE POLICY own_record ON employees
    FOR UPDATE
    USING (employee_id = current_setting('app.current_user_id')::int)
    WITH CHECK (employee_id = current_setting('app.current_user_id')::int);

-- Policy: users can only insert employees in their department
CREATE POLICY insert_own_dept ON employees
    FOR INSERT
    WITH CHECK (department_id = current_setting('app.current_dept')::int);

-- Policy: users can only delete their own department's employees
CREATE POLICY delete_own_dept ON employees
    FOR DELETE
    USING (department_id = current_setting('app.current_dept')::int);

-- Set context (usually done in app layer / connection setup)
SET app.current_dept = '1';
SET app.current_user_id = '5';

-- Policy with subquery (multi-tenant pattern)
CREATE POLICY tenant_isolation ON orders
    FOR ALL
    USING (customer_id IN (
        SELECT customer_id FROM customers WHERE tenant_id = current_setting('app.tenant_id')::int
    ));

-- Force RLS even for table owner (important!)
ALTER TABLE employees FORCE ROW LEVEL SECURITY;

-- Disable / drop
ALTER TABLE employees DISABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS same_dept ON employees;

-- ============================================
-- 25. PERMISSIONS (GRANT / REVOKE)
-- ============================================
-- Grant read access
GRANT SELECT ON employees TO readonly_user;

-- Grant read + write
GRANT SELECT, INSERT, UPDATE ON employees TO write_user;

-- Grant all privileges
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;

-- Revoke
REVOKE INSERT ON employees FROM write_user;

-- Revoke all
REVOKE ALL ON employees FROM write_user;

-- Grant usage on schema
GRANT USAGE ON SCHEMA public TO readonly_user;

-- Grant execute on functions
GRANT EXECUTE ON FUNCTION get_salary(INT) TO readonly_user;
