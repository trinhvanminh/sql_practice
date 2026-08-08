# SQL Interview Practice

Practice SQL queries for technical interviews using PostgreSQL and DBeaver.

## Prerequisites

- [PostgreSQL](https://www.postgresql.org/) installed and running
- [DBeaver](https://dbeaver.io/) or any SQL client

## Quick Start

### 1. Create the database

```bash
psql -U postgres -f setup_database.sql
```

Or in DBeaver: right-click on PostgreSQL connection → Open SQL Editor → open `setup_database.sql` → Run.

### 2. Connect to the database

```bash
psql -U postgres -d sql_practice
```

Or in DBeaver: create a new connection with database `sql_practice`.

### 3. Practice

Open `interview_questions.sql` in DBeaver, write your answers below each question, then run to test.

### 4. Check answers

Compare your solutions against `answers.sql`.

## Files

| File | Description |
|------|-------------|
| `setup_database.sql` | Creates 9 tables with sample data |
| `interview_questions.sql` | 80 questions sorted by difficulty (Easy → Hard) |
| `answers.sql` | Solutions for all 80 questions |
| `cheat_sheet.sql` | SQL syntax reference (25 sections, Easy → Hard) |

## Database Schema

```
employees          → employee info, salary, department
departments        → department names, locations, budgets
projects           → project details and budgets
employee_projects  → many-to-many link (who works on what)
orders             → customer orders with dates and status
order_items        → line items per order (product, quantity, price)
products           → product catalog with categories and stock
customers          → customer info and signup dates
salaries_history   → salary changes over time
```

## Questions by Level

| Level | Topics | Questions |
|-------|--------|-----------|
| 1 | SELECT, WHERE, LIKE, DISTINCT | Q1 - Q8 |
| 2 | ORDER BY, LIMIT | Q9 - Q12 |
| 3 | ILIKE, BETWEEN, IS NULL, NOT LIKE | Q13 - Q17 |
| 4 | COUNT, AVG, SUM, GROUP BY, HAVING | Q18 - Q25 |
| 5 | INNER, LEFT, RIGHT, Self JOIN | Q26 - Q33 |
| 6 | Subqueries (WHERE, IN, Correlated) | Q34 - Q39 |
| 7 | ROW_NUMBER, RANK, LAG, LEAD | Q40 - Q45 |
| 8 | CTEs, Recursive CTEs | Q46 - Q50 |
| 9 | INSERT, UPDATE, DELETE | Q51 - Q55 |
| 10 | RETURNING, UPSERT, DELETE with JOIN | Q56 - Q60 |
| 11 | INDEX, VIEW, EXPLAIN | Q61 - Q64 |
| 12 | ARRAY_AGG, STRING_AGG, BOOL_AND, PERCENTILE_CONT | Q65 - Q69 |
| 13 | ON DELETE CASCADE, FUNCTION, PROCEDURE, RLS, GRANT | Q70 - Q74 |
| Bonus | Real interview challenges | Q75 - Q80 |

## Cheat Sheet Sections (25)

| # | Section | Difficulty |
|---|---------|------------|
| 1 | BASIC SYNTAX | Easy |
| 2 | COMPARISON & PATTERN OPERATORS | Easy |
| 3 | LOGICAL OPERATORS | Easy |
| 4 | AGGREGATE FUNCTIONS | Easy |
| 5 | GROUP BY RULE | Medium |
| 6 | JOINS | Medium |
| 7 | SET OPERATIONS | Medium |
| 8 | CASE EXPRESSION | Medium |
| 9 | SUBQUERIES | Medium |
| 10 | WINDOW FUNCTIONS | Medium-Hard |
| 11 | CTEs | Medium-Hard |
| 12 | DATE FUNCTIONS | Medium |
| 13 | STRING FUNCTIONS | Medium |
| 14 | NUMERIC FUNCTIONS | Medium |
| 15 | COMMON PATTERNS | Hard |
| 16 | DDL (CREATE, ALTER, DROP) | Medium |
| 17 | DML (INSERT, UPDATE, DELETE) | Medium |
| 18 | TRANSACTIONS | Medium |
| 19 | VIEWS | Easy |
| 20 | QUERY EXECUTION ORDER | Medium |
| 21 | PERFORMANCE TIPS | Medium |
| 22 | JSON FUNCTIONS | Hard |
| 23 | STORED PROCEDURES & FUNCTIONS | Hard |
| 24 | ROW LEVEL SECURITY (RLS) | Hard |
| 25 | PERMISSIONS (GRANT/REVOKE) | Hard |

## Study Plan

**Day 1-2:** Levels 1-3 (basics, sorting, pattern matching)

**Day 3-4:** Levels 4-5 (aggregation + joins - very common in interviews)

**Day 5:** Level 6 (subqueries)

**Day 6-7:** Level 7 (window functions - frequently tested)

**Day 8:** Levels 8-9 (CTEs, DML)

**Day 9:** Levels 10-11 (advanced DML, schema)

**Day 10:** Levels 12-13 (advanced aggregates, procedures, security) + Bonus

## Tips

- Practice typing queries without looking at answers
- Time yourself: aim for 5-10 minutes per question
- Explain your approach out loud as if in an interview
- Focus on **Joins** and **Window Functions** - they come up most often
- Use the **cheat_sheet.sql** as quick reference when stuck
