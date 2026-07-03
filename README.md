# 🗄️ SQL: Zero to Pro

> A complete, self-paced SQL learning repository — from database fundamentals through advanced performance tuning and real-world schema design. Everything lives in this single README, organized module by module.

![SQL](https://img.shields.io/badge/SQL-Learning-blue)
![Status](https://img.shields.io/badge/Status-In%20Progress-yellow)
![Level](https://img.shields.io/badge/Level-Beginner%20to%20Advanced-green)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

**Author:** Yukta Patel — IT Technical Support Engineer, self-studying DevOps, Cloud, and Database technologies.

---

## 📌 About This Repository

This is a personal, self-paced SQL learning repository — not a record of professional or production work. It documents SQL from the ground up (what a database even is) through advanced, job-ready topics: indexing internals, normalization, transactions, stored programs, performance tuning, and real-world schema design.

Everything here is self-study and lab practice, documented honestly — no fabricated projects, no claimed production experience.

**Sample database used throughout (Modules 1–19):** `Employee_Management`

```text
Departments: department_id (PK), department_name, location
Employees:   employee_id (PK), first_name, last_name, email, phone,
             hire_date, salary, department_id (FK), manager_id (FK, self-referencing)
Projects:    project_id (PK), project_name, start_date, end_date, department_id (FK)
```

Module 21 (Real-World Application Concepts) introduces separate, purpose-built schemas (e-commerce, banking, hospital, etc.) since those scenarios need their own domain models.

---

## ✅ Module Checklist

- [x] Module 1 — Database Fundamentals
- [x] Module 2 — SQL Language Basics
- [x] Module 3 — Data Types
- [x] Module 4 — Constraints
- [x] Module 5 — CRUD Operations
- [x] Module 6 — Filtering & Conditions
- [x] Module 7 — Functions
- [x] Module 8 — Aggregate Functions
- [x] Module 9 — Joins
- [x] Module 10 — Subqueries
- [x] Module 11 — Indexing
- [x] Module 12 — Normalization
- [x] Module 13 — Transactions
- [x] Module 14 — Locks & Concurrency
- [x] Module 15 — Views
- [x] Module 16 — Stored Programs
- [x] Module 17 — Triggers
- [x] Module 18 — Performance Optimization
- [x] Module 19 — Advanced Features
- [x] Module 20 — Database Design
- [x] Module 21 — Real-World Application Concepts

---

## Table of Contents

1. [Database Fundamentals](#module-1--database-fundamentals)
2. [SQL Language Basics](#module-2--sql-language-basics)
3. [Data Types](#module-3--data-types)
4. [Constraints](#module-4--constraints)
5. [CRUD Operations](#module-5--crud-operations)
6. [Filtering & Conditions](#module-6--filtering--conditions)
7. [Functions](#module-7--functions)
8. [Aggregate Functions](#module-8--aggregate-functions)
9. [Joins](#module-9--joins)
10. [Subqueries](#module-10--subqueries)
11. [Indexing](#module-11--indexing)
12. [Normalization](#module-12--normalization)
13. [Transactions](#module-13--transactions)
14. [Locks & Concurrency](#module-14--locks--concurrency)
15. [Views](#module-15--views)
16. [Stored Programs](#module-16--stored-programs)
17. [Triggers](#module-17--triggers)
18. [Performance Optimization](#module-18--performance-optimization)
19. [Advanced Features](#module-19--advanced-features)
20. [Database Design](#module-20--database-design)
21. [Real-World Application Concepts](#module-21--real-world-application-concepts)

---

## Module 1 — Database Fundamentals

### What is a DBMS
A **Database Management System (DBMS)** is software that lets applications create, read, update, and delete data in an organized, reliable way, instead of relying on raw flat files. It handles storage, retrieval, security, and concurrent access.

### What is an RDBMS
A **Relational Database Management System (RDBMS)** is a DBMS built around the relational model — data organized into tables (relations) that can be linked via keys. MySQL, PostgreSQL, SQL Server, and Oracle are all RDBMSs.

### RDBMS Architecture Overview
Most RDBMSs share a layered structure: a **connection layer** (handles client connections), a **query processing layer** (parses and optimizes SQL), and a **storage layer** (actually reads/writes data to disk, often via a pluggable storage engine in MySQL's case).

### Client–Server Model
An RDBMS typically runs as a **server** process, and applications (or tools like MySQL Workbench) connect to it as **clients** over a network protocol (even if that "network" is just localhost). Multiple clients can connect to the same server concurrently.

### Data vs. Information
**Data** is raw, unprocessed facts (e.g., `52000`, `"Raj"`). **Information** is data that's been organized or interpreted to have meaning (e.g., "Raj earns ₹52,000/year in the Sales department"). Databases store data; well-written queries turn it into information.

### SQL vs. NoSQL
**SQL (relational) databases** store structured data in tables with fixed schemas and strong consistency guarantees. **NoSQL databases** (document, key-value, column-family, graph) offer flexible schemas and often prioritize horizontal scalability over strict relational structure. Neither is universally "better" — the right choice depends on the data shape and consistency needs.

```text
SQL example use case: an accounting system needing strict consistency and relationships
NoSQL example use case: a product catalog with widely varying, unstructured attributes
```

### Installation & Setup
Setting up an RDBMS typically involves installing the server software, starting the service, and securing the initial installation (setting a strong root/admin password, removing default test accounts).

```bash
# Example (MySQL on Ubuntu)
sudo apt install mysql-server
sudo systemctl start mysql
sudo mysql_secure_installation
```

### Data Directory Basics
The **data directory** is where the RDBMS physically stores its database files on disk (e.g., `/var/lib/mysql` for MySQL by default). Understanding this matters for backups, disk space planning, and troubleshooting.

### Storage Engines Overview
Some RDBMSs (notably MySQL) support **pluggable storage engines** — different mechanisms for how a table's data is actually stored and managed. InnoDB (transactional, row-level locking) is the modern default; MyISAM (no transactions, table-level locking) is largely legacy. This choice affects what features (like transactions and foreign keys) a table actually supports.

**Interview Questions:**
1. What's the difference between a DBMS and an RDBMS?
2. Why might a team choose NoSQL over SQL for a specific project?
3. What does the client-server model mean in the context of a database?

---

## Module 2 — SQL Language Basics

### SQL Categories (DDL, DML, DCL, TCL)
SQL commands are grouped by purpose:
```text
DDL (Data Definition)     -> CREATE, ALTER, DROP, TRUNCATE
DML (Data Manipulation)   -> INSERT, UPDATE, DELETE
DQL (Data Query)          -> SELECT
DCL (Data Control)        -> GRANT, REVOKE
TCL (Transaction Control) -> COMMIT, ROLLBACK, SAVEPOINT
```

### CREATE Database
```sql
CREATE DATABASE Employee_Management;
USE Employee_Management;
```

### DROP Database
```sql
DROP DATABASE IF EXISTS Old_Test_DB;
```
⚠️ Irreversible — removes the database and everything in it.

### CREATE Table
```sql
CREATE TABLE Departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    location        VARCHAR(50)
);

CREATE TABLE Employees (
    employee_id   INT PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    email         VARCHAR(100) UNIQUE,
    phone         VARCHAR(20),
    hire_date     DATE DEFAULT (CURRENT_DATE),
    salary        DECIMAL(10,2) CHECK (salary > 0),
    department_id INT,
    manager_id    INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (manager_id) REFERENCES Employees(employee_id)
);
```

### ALTER Table
```sql
ALTER TABLE Employees ADD COLUMN employment_status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE Employees MODIFY COLUMN phone VARCHAR(25);   -- MySQL syntax
```

### RENAME Table
```sql
ALTER TABLE Employees RENAME TO Staff;   -- then rename back if just practicing
ALTER TABLE Staff RENAME TO Employees;
```

### TRUNCATE Table
```sql
TRUNCATE TABLE Projects_Staging;   -- removes all rows instantly, keeps structure
```

### DROP Table
```sql
DROP TABLE IF EXISTS Projects_Staging;   -- removes the table entirely
```

**Common Mistake:** Confusing `TRUNCATE` (empties a table, keeps structure) with `DROP` (removes the table entirely) with `DELETE` (removes rows, filterable with `WHERE`).

**Interview Questions:**
1. What are the five SQL command categories, and what does each manage?
2. What's the difference between `TRUNCATE`, `DELETE`, and `DROP`?
3. Why must `Departments` be created before `Employees` in this schema?

---

## Module 3 — Data Types

### Numeric Data Types
```sql
INT              -- whole numbers (employee counts, IDs)
DECIMAL(10,2)    -- exact precision, ideal for currency (salary)
FLOAT / DOUBLE   -- approximate precision, avoid for money
TINYINT          -- small range, often used for flags (0/1)
```

### String Data Types
```sql
CHAR(n)          -- fixed-length (e.g., CHAR(2) for a state code)
VARCHAR(n)       -- variable-length, most common for names/emails
TEXT             -- long-form text (e.g., project descriptions)
```

### Date & Time Data Types
```sql
DATE             -- e.g., hire_date
DATETIME         -- date + time
TIMESTAMP        -- date + time, often auto-updating, timezone-aware in some RDBMSs
```

### Boolean Type
Standard SQL doesn't have a universal `BOOLEAN` — MySQL implements it as a synonym for `TINYINT(1)` (0 = false, 1 = true); PostgreSQL has a native `BOOLEAN` type.
```sql
is_active BOOLEAN DEFAULT TRUE;   -- PostgreSQL
is_active TINYINT(1) DEFAULT 1;   -- MySQL equivalent
```

### ENUM & SET (MySQL-specific)
```sql
project_status ENUM('Active', 'Completed', 'On Hold') DEFAULT 'Active';
skill_tags SET('SQL', 'Python', 'Linux', 'Networking');   -- multiple values allowed
```

### JSON Data Type
Modern MySQL/PostgreSQL support a native `JSON` type for semi-structured data within a relational table.
```sql
CREATE TABLE EmployeePreferences (
    employee_id INT PRIMARY KEY,
    preferences JSON
);
INSERT INTO EmployeePreferences VALUES (1, '{"theme": "dark", "notifications": true}');
```

**Best Practice:** Match the type to the real-world meaning of the data — `DECIMAL` for money (never `FLOAT`), proper `DATE`/`DATETIME` types for dates (never plain text).

**Interview Questions:**
1. Why is `DECIMAL` preferred over `FLOAT` for currency?
2. What's the difference between `CHAR` and `VARCHAR`?
3. Does standard SQL have a native `BOOLEAN` type?

---

## Module 4 — Constraints

### Primary Key
Uniquely identifies each row; only one per table.
```sql
employee_id INT PRIMARY KEY
```

### Foreign Key
Links a column to another table's primary key, enforcing referential integrity.
```sql
FOREIGN KEY (department_id) REFERENCES Departments(department_id)
```

### Unique
Ensures no duplicate values in a column (a table can have multiple `UNIQUE` constraints).
```sql
email VARCHAR(100) UNIQUE
```

### Not Null
Requires a value — the column can never be left empty.
```sql
first_name VARCHAR(50) NOT NULL
```

### Default
Supplies a value automatically when none is provided.
```sql
hire_date DATE DEFAULT (CURRENT_DATE)
```

### Check Constraint
Enforces a business rule directly at the database level.
```sql
salary DECIMAL(10,2) CHECK (salary > 0)
```

**Common Mistake:** Confusing `PRIMARY KEY` and `UNIQUE` — a table can have only one primary key, but multiple unique constraints; unique columns can typically allow one `NULL`, primary key columns cannot allow any.

**Interview Questions:**
1. What's the difference between `PRIMARY KEY` and `UNIQUE`?
2. What happens when you try to insert a row that violates a `FOREIGN KEY` constraint?
3. Why use a `CHECK` constraint instead of validating only in application code?

---

## Module 5 — CRUD Operations

### INSERT
```sql
INSERT INTO Departments (department_id, department_name, location) VALUES
(10, 'IT Support', 'Surat'),
(20, 'Sales', 'Mumbai');

INSERT INTO Employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, manager_id) VALUES
(1, 'Aisha', 'Khan', 'aisha.khan@example.com', '2022-01-15', 65000.00, 10, NULL),
(2, 'Neha', 'Verma', 'neha.verma@example.com', '2023-06-01', 48000.00, 10, 1);
```

### UPDATE
```sql
UPDATE Employees
SET salary = 58000.00
WHERE employee_id = 2;
```
⚠️ Always double-check `WHERE` — omitting it updates every row.

### DELETE
```sql
DELETE FROM Employees
WHERE employee_id = 2;
```

### SELECT
```sql
SELECT first_name, last_name, salary FROM Employees;
```

### WHERE Clause
```sql
SELECT * FROM Employees WHERE department_id = 10 AND salary > 50000;
```

### ORDER BY
```sql
SELECT first_name, salary FROM Employees ORDER BY salary DESC;
```

### LIMIT
```sql
SELECT first_name, salary FROM Employees ORDER BY salary DESC LIMIT 3;
```

### DISTINCT
```sql
SELECT DISTINCT department_id FROM Employees;
```

**Interview Questions:**
1. What's the risk of running `UPDATE`/`DELETE` without a `WHERE` clause?
2. Does `DISTINCT` apply to a single column or the whole row when multiple columns are selected?
3. Is result order guaranteed without `ORDER BY`?

---

## Module 6 — Filtering & Conditions

### AND / OR / NOT
```sql
SELECT * FROM Employees WHERE department_id = 10 AND salary > 50000;
SELECT * FROM Employees WHERE department_id = 10 OR department_id = 20;
SELECT * FROM Employees WHERE NOT department_id = 10;
```

### IN
```sql
SELECT * FROM Employees WHERE department_id IN (10, 20);
```

### BETWEEN
```sql
SELECT * FROM Employees WHERE salary BETWEEN 50000 AND 60000;   -- inclusive
```

### LIKE
```sql
SELECT * FROM Employees WHERE email LIKE '%@example.com';
```

### IS NULL
```sql
SELECT * FROM Employees WHERE manager_id IS NULL;
```
⚠️ `WHERE manager_id = NULL` never works — `NULL` requires `IS NULL` / `IS NOT NULL`.

### Wildcards
```text
%  -> matches zero or more characters
_  -> matches exactly one character
```
```sql
SELECT * FROM Employees WHERE first_name LIKE 'A%';   -- starts with A
```

**Interview Questions:**
1. Why doesn't `= NULL` work in a `WHERE` clause?
2. What's the difference between `%` and `_` wildcards?
3. How would you rewrite `BETWEEN 50000 AND 60000` using comparison operators?

---

## Module 7 — Functions

### String Functions
```sql
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM Employees;
SELECT SUBSTRING(email, 1, 5) AS email_prefix FROM Employees;
SELECT LENGTH(first_name) FROM Employees;
SELECT UPPER(first_name), LOWER(email) FROM Employees;
SELECT TRIM('  Aisha  ') AS trimmed_name;
```

### Numeric Functions
```sql
SELECT ROUND(salary / 12, 2) AS monthly_salary FROM Employees;
SELECT CEIL(4.2), FLOOR(4.8);   -- 5, 4
```

### Date Functions
```sql
SELECT NOW();                                    -- current date + time
SELECT CURDATE();                                -- current date only
SELECT DATE_ADD(hire_date, INTERVAL 1 YEAR) FROM Employees;  -- 1-year anniversary
SELECT DATEDIFF(CURDATE(), hire_date) AS days_employed FROM Employees;
```

**Common Mistake:** Applying a function to an indexed column in `WHERE` (e.g., `WHERE YEAR(hire_date) = 2024`) can prevent the database from using an index — prefer range comparisons (`hire_date >= '2024-01-01' AND hire_date < '2025-01-01'`).

**Interview Questions:**
1. What's the difference between `NOW()` and `CURDATE()`?
2. Why can wrapping a column in a function inside `WHERE` hurt performance?
3. How would you get each employee's tenure in days?

---

## Module 8 — Aggregate Functions

### COUNT, SUM, AVG, MIN, MAX
```sql
SELECT
    COUNT(*) AS total_employees,
    SUM(salary) AS total_payroll,
    AVG(salary) AS average_salary,
    MIN(salary) AS lowest_salary,
    MAX(salary) AS highest_salary
FROM Employees;
```

### GROUP BY
```sql
SELECT department_id, COUNT(*) AS headcount, AVG(salary) AS avg_salary
FROM Employees
GROUP BY department_id;
```

### HAVING
```sql
SELECT department_id, COUNT(*) AS headcount
FROM Employees
GROUP BY department_id
HAVING COUNT(*) > 2;
```

**Common Mistake:** Using `WHERE` to filter on an aggregate result — `WHERE` runs before grouping, so aggregate conditions must go in `HAVING`.

**Interview Questions:**
1. What's the difference between `WHERE` and `HAVING`?
2. What rule governs which non-aggregated columns can appear in `SELECT` alongside `GROUP BY`?
3. Which aggregate functions ignore `NULL` values automatically?

---

## Module 9 — Joins

### INNER JOIN
```sql
SELECT e.first_name, d.department_name
FROM Employees e
INNER JOIN Departments d ON e.department_id = d.department_id;
```

### LEFT JOIN
```sql
SELECT d.department_name, e.first_name
FROM Departments d
LEFT JOIN Employees e ON d.department_id = e.department_id;   -- keeps depts with 0 employees
```

### RIGHT JOIN
```sql
SELECT e.first_name, d.department_name
FROM Employees e
RIGHT JOIN Departments d ON e.department_id = d.department_id;   -- mirror of LEFT JOIN
```

### FULL JOIN (Conceptual)
Not natively supported in MySQL — simulated via `UNION` of `LEFT JOIN` and `RIGHT JOIN`:
```sql
SELECT e.first_name, d.department_name FROM Employees e LEFT JOIN Departments d ON e.department_id = d.department_id
UNION
SELECT e.first_name, d.department_name FROM Employees e RIGHT JOIN Departments d ON e.department_id = d.department_id;
```

### SELF JOIN
```sql
SELECT emp.first_name AS employee_name, mgr.first_name AS manager_name
FROM Employees emp
LEFT JOIN Employees mgr ON emp.manager_id = mgr.employee_id;
```

### CROSS JOIN
```sql
SELECT d.department_name, p.project_name
FROM Departments d
CROSS JOIN Projects p;   -- every department paired with every project (Cartesian product)
```

**Interview Questions:**
1. What's the key difference between `INNER JOIN` and `LEFT JOIN`?
2. How would you simulate a `FULL JOIN` in MySQL?
3. What makes a self join different from a regular join?

---

## Module 10 — Subqueries

### Single-Row Subquery
```sql
SELECT first_name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);
```

### Multi-Row Subquery
```sql
SELECT first_name FROM Employees
WHERE department_id IN (SELECT department_id FROM Departments WHERE location = 'Surat');
```

### Correlated Subquery
```sql
SELECT e1.first_name, e1.department_id, e1.salary
FROM Employees e1
WHERE e1.salary > (
    SELECT AVG(e2.salary) FROM Employees e2 WHERE e2.department_id = e1.department_id
);
```

### EXISTS
```sql
SELECT department_name FROM Departments d
WHERE EXISTS (SELECT 1 FROM Employees e WHERE e.department_id = d.department_id);
```

### ANY
```sql
SELECT first_name FROM Employees
WHERE salary > ANY (SELECT salary FROM Employees WHERE department_id = 40);
```

### ALL
```sql
SELECT first_name FROM Employees
WHERE salary > ALL (SELECT salary FROM Employees WHERE department_id = 40);
```

**Interview Questions:**
1. What makes a subquery "correlated" versus a standalone subquery?
2. How is `EXISTS` different from `IN` in terms of what it checks?
3. What's the difference between `ANY` and `ALL` in a comparison?

---

## Module 11 — Indexing

### What is an Index
A structure that lets the database find rows quickly without scanning the whole table — similar to a book's index.
```sql
CREATE INDEX idx_employees_department ON Employees (department_id);
```

### Clustered Index
Determines the *physical* storage order of table rows. In InnoDB (MySQL), the primary key **is** the clustered index.

### Non-Clustered Index
A separate structure that points back to the actual row — doesn't change physical row order. Most `CREATE INDEX` statements create non-clustered indexes.

### Composite Index
An index on multiple columns together, useful when queries commonly filter on that combination.
```sql
CREATE INDEX idx_dept_salary ON Employees (department_id, salary);
```

### Unique Index
Enforces uniqueness while also speeding up lookups (a `UNIQUE` constraint creates one automatically).

### Full-Text Index
Optimized for searching within large text fields (e.g., project descriptions) rather than exact matches.
```sql
CREATE FULLTEXT INDEX idx_project_desc ON Projects (project_name);
```

### When to Use an Index
Columns frequently used in `WHERE`, `JOIN`, or `ORDER BY` — especially on large tables.

### When NOT to Use an Index
Small tables, columns rarely queried, or columns updated extremely frequently (every index adds write overhead).

**Interview Questions:**
1. What's the difference between a clustered and non-clustered index?
2. Why isn't it a good idea to index every column?
3. What's a composite index, and when would you use one?

---

## Module 12 — Normalization

### First Normal Form (1NF)
Each column holds atomic (indivisible) values, and each row is unique — no repeating groups or comma-separated lists in a single cell.

### Second Normal Form (2NF)
Must be in 1NF, and every non-key column must depend on the *entire* primary key (relevant mainly for composite keys) — no partial dependency.

### Third Normal Form (3NF)
Must be in 2NF, and non-key columns must depend only on the primary key — not on other non-key columns (no transitive dependency). Example: storing `department_name` directly on the `Employees` table (instead of just `department_id`) would violate 3NF, since `department_name` depends on `department_id`, not on `employee_id`.

### BCNF (Boyce-Codd Normal Form)
A stricter version of 3NF that handles certain edge cases involving multiple overlapping candidate keys.

### Denormalization
Deliberately introducing some redundancy (breaking strict normal form) to improve read performance for specific, well-understood reporting needs — a trade-off, not a mistake, when done intentionally.

**Interview Questions:**
1. What problem does normalization solve?
2. Give an example of a 3NF violation and how you'd fix it.
3. Why might a team deliberately denormalize part of a schema?

---

## Module 13 — Transactions

### ACID Properties
```text
Atomicity   -> all steps succeed together, or none do
Consistency -> the database moves between valid states only
Isolation   -> concurrent transactions don't interfere with each other
Durability  -> committed changes survive even a crash
```

### COMMIT
```sql
BEGIN;
UPDATE Employees SET department_id = 20 WHERE employee_id = 3;
COMMIT;   -- makes the change permanent
```

### ROLLBACK
```sql
BEGIN;
UPDATE Employees SET salary = salary * 1.5 WHERE department_id = 10;  -- mistake!
ROLLBACK;   -- undoes everything since BEGIN
```

### SAVEPOINT
```sql
BEGIN;
UPDATE Employees SET department_id = 20 WHERE employee_id = 3;
SAVEPOINT after_dept_change;
-- something else goes wrong here
ROLLBACK TO after_dept_change;   -- undo only what came after the savepoint
COMMIT;
```

### Autocommit
Most RDBMSs run in **autocommit mode** by default — every statement commits immediately unless a transaction is explicitly started with `BEGIN`/`START TRANSACTION`.

### Deadlock
Occurs when two transactions each hold a lock the other needs, and neither can proceed. Most RDBMSs detect this automatically and abort one transaction so the other can continue.

**Interview Questions:**
1. What does each letter in ACID stand for?
2. What's the difference between `ROLLBACK` and `ROLLBACK TO SAVEPOINT`?
3. What is a deadlock, and how do most databases handle it?

---

## Module 14 — Locks & Concurrency

### Row-Level Lock
Locks only the specific row(s) being modified — allows other transactions to work on different rows concurrently. InnoDB uses row-level locking.

### Table-Level Lock
Locks the entire table — simpler but blocks more concurrent activity. MyISAM uses table-level locking.

### Shared Lock
Allows multiple transactions to read the same data concurrently, but blocks writes until released.

### Exclusive Lock
Held by a transaction that's writing — blocks both reads and writes from other transactions until released.

### Isolation Levels
```text
Read Uncommitted -> can see other transactions' uncommitted changes (dirty reads possible)
Read Committed    -> only sees committed data (most common default, e.g., PostgreSQL)
Repeatable Read   -> same query returns the same result throughout the transaction (MySQL InnoDB default)
Serializable      -> strictest; transactions behave as if run one at a time
```

**Interview Questions:**
1. Why does InnoDB's row-level locking allow better concurrency than MyISAM's table-level locking?
2. What's a "dirty read," and which isolation level allows it?
3. What's the trade-off of using the `Serializable` isolation level?

---

## Module 15 — Views

### Create View
```sql
CREATE VIEW EmployeeDepartmentView AS
SELECT e.employee_id, e.first_name, e.last_name, d.department_name
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id;
```

### Update View
```sql
CREATE OR REPLACE VIEW EmployeeDepartmentView AS
SELECT e.employee_id, e.first_name, e.last_name, d.department_name, e.salary
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id;
```

### Drop View
```sql
DROP VIEW IF EXISTS EmployeeDepartmentView;
```

### Advantages & Limitations
**Advantages:** simplifies repeated complex queries, can restrict visible columns/rows for certain users.
**Limitations:** a standard view doesn't store data physically (re-runs the query each time), and not all views support `INSERT`/`UPDATE` through them (depends on complexity).

**Interview Questions:**
1. Does a standard view store data physically?
2. What's a good reason to create a view instead of repeating a query?
3. Can every view be used to `INSERT` or `UPDATE` data?

---

## Module 16 — Stored Programs

### Stored Procedures
```sql
CREATE PROCEDURE GiveRaise (IN emp_id INT, IN raise_amount DECIMAL(10,2))
BEGIN
    UPDATE Employees SET salary = salary + raise_amount WHERE employee_id = emp_id;
END;

CALL GiveRaise(3, 2000.00);
```

### Functions
```sql
CREATE FUNCTION GetAnnualSalary(monthly_salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
RETURN monthly_salary * 12;
```

### Parameters
`IN` (input only), `OUT` (output only), `INOUT` (both) — control how data flows in and out of a procedure.

### Variables
```sql
DECLARE total_headcount INT;
SET total_headcount = (SELECT COUNT(*) FROM Employees);
```

### IF Condition
```sql
IF salary > 60000 THEN
    SET bonus = 5000;
ELSE
    SET bonus = 2000;
END IF;
```

### CASE
```sql
SELECT first_name,
    CASE WHEN salary >= 60000 THEN 'High' WHEN salary >= 50000 THEN 'Medium' ELSE 'Entry' END AS band
FROM Employees;
```

### LOOP
```sql
loop_label: LOOP
    -- statements
    IF some_condition THEN
        LEAVE loop_label;
    END IF;
END LOOP;
```

### WHILE
```sql
WHILE counter < 10 DO
    SET counter = counter + 1;
END WHILE;
```

**Interview Questions:**
1. What's the difference between a stored procedure and a stored function?
2. What do `IN`, `OUT`, and `INOUT` parameters control?
3. When would a `LOOP` be more appropriate than a `WHILE` loop?

---

## Module 17 — Triggers

### BEFORE INSERT / AFTER INSERT
```sql
CREATE TRIGGER trg_before_employee_insert
BEFORE INSERT ON Employees
FOR EACH ROW
SET NEW.hire_date = COALESCE(NEW.hire_date, CURRENT_DATE);
```

### BEFORE UPDATE / AFTER UPDATE
```sql
CREATE TABLE SalaryChangeLog (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT, old_salary DECIMAL(10,2), new_salary DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TRIGGER trg_after_salary_update
AFTER UPDATE ON Employees
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO SalaryChangeLog (employee_id, old_salary, new_salary)
        VALUES (OLD.employee_id, OLD.salary, NEW.salary);
    END IF;
END;
```

### BEFORE DELETE / AFTER DELETE
```sql
CREATE TRIGGER trg_after_employee_delete
AFTER DELETE ON Employees
FOR EACH ROW
INSERT INTO EmployeeDeletionLog (employee_id, deleted_at) VALUES (OLD.employee_id, NOW());
```

**Interview Questions:**
1. What's the difference between a `BEFORE` and an `AFTER` trigger?
2. What do `OLD` and `NEW` refer to inside a trigger?
3. What's a risk of relying heavily on triggers for business logic?

---

## Module 18 — Performance Optimization

### EXPLAIN
```sql
EXPLAIN SELECT * FROM Employees WHERE department_id = 10;
```
Shows how the database plans to execute the query — whether it uses an index or scans the full table.

### Execution Plan
The step-by-step plan the optimizer chooses (e.g., which index to use, join order) — read via `EXPLAIN` or `EXPLAIN ANALYZE` (where supported).

### Query Optimization
Select only needed columns, filter as early as possible, and structure joins/subqueries to avoid unnecessary work.

### Avoid Full Table Scan
A full table scan reads every row — usually a sign a useful index is missing on a frequently filtered column.

### Index Optimization
Add indexes for columns used often in `WHERE`/`JOIN`/`ORDER BY`; avoid over-indexing columns that are rarely queried but frequently written.

### Query Rewriting
```sql
-- Less optimal: function wrapped around an indexed column blocks index use
SELECT * FROM Employees WHERE YEAR(hire_date) = 2024;

-- More optimal: range condition can use an index on hire_date
SELECT * FROM Employees WHERE hire_date >= '2024-01-01' AND hire_date < '2025-01-01';
```

**Interview Questions:**
1. What does `EXPLAIN` tell you about a query?
2. Why does wrapping an indexed column in a function often hurt performance?
3. Name two habits that generally improve query performance.

---

## Module 19 — Advanced Features

### Partitioning
Splits a large table into smaller physical pieces (e.g., by date range) while still being queried as one logical table — improves manageability and query performance on very large tables.

### Replication
Copies data from a primary server to one or more replicas, used for read scaling, backups, and high availability.

### Backup & Restore
```bash
# Logical backup
mysqldump -u root -p Employee_Management > backup.sql

# Restore
mysql -u root -p Employee_Management < backup.sql
```

### Import / Export
```sql
-- Exporting query results to CSV (MySQL)
SELECT * FROM Employees INTO OUTFILE '/tmp/employees.csv'
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';
```

### MySQL Logs
Error log (server issues), general query log (every query, for debugging), slow query log (queries exceeding a time threshold — key for performance tuning).

### Event Scheduler
MySQL's built-in job scheduler for running SQL on a recurring schedule, similar to a cron job inside the database.
```sql
CREATE EVENT purge_old_logs
ON SCHEDULE EVERY 1 DAY
DO DELETE FROM SalaryChangeLog WHERE changed_at < NOW() - INTERVAL 1 YEAR;
```

### Cursors
Allow row-by-row processing inside a stored procedure — used sparingly, since set-based SQL is usually faster.
```sql
DECLARE emp_cursor CURSOR FOR SELECT employee_id FROM Employees;
```

**Interview Questions:**
1. What problem does partitioning solve for very large tables?
2. What's the difference between replication and backup?
3. Why are cursors generally used sparingly in SQL?

---

## Module 20 — Database Design

### ER Diagrams
A visual representation of entities (tables), their attributes, and the relationships between them — the standard first step in schema design.

### One-to-One Relationship
Each row in Table A relates to exactly one row in Table B (e.g., `Employees` and a separate `EmployeeSecurityBadge` table).

### One-to-Many Relationship
One row in Table A relates to many rows in Table B (e.g., one `Department` has many `Employees`) — the most common relationship type.

### Many-to-Many Relationship
Rows in Table A can relate to many rows in Table B, and vice versa (e.g., `Employees` and `Projects`, since an employee can work on multiple projects and a project has multiple employees) — requires a junction table.

### Junction Table
A table that resolves a many-to-many relationship by holding foreign keys to both sides.
```sql
CREATE TABLE EmployeeProjects (
    employee_id INT,
    project_id  INT,
    role        VARCHAR(50),
    PRIMARY KEY (employee_id, project_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);
```

### Schema Design Best Practices
Normalize to at least 3NF by default, index thoughtfully, name tables/columns consistently and descriptively, and only denormalize deliberately for a proven performance reason.

**Interview Questions:**
1. How is a many-to-many relationship implemented in a relational schema?
2. What's the difference between a one-to-many and a many-to-many relationship?
3. Why start schema design with an ER diagram rather than jumping straight into `CREATE TABLE`?

---

## Module 21 — Real-World Application Concepts

Each of these is a conceptual schema sketch — the goal is recognizing the core entities and relationships, not memorizing an exact production schema.

### 🛒 E-Commerce Database Design
Core entities: `Customers`, `Products`, `Orders`, `OrderItems` (junction table between Orders and Products), `Categories`, `Payments`. Key relationship: one `Order` has many `OrderItems`; one `Product` can appear in many `OrderItems`.

### 🏦 Banking System Design
Core entities: `Customers`, `Accounts`, `Transactions`, `Branches`. Key concern: `Transactions` must be handled with strict ACID guarantees — a transfer is really two linked updates (debit + credit) that must succeed or fail together.

### 💰 Loan Management System
Core entities: `Applicants`, `Loans`, `RepaymentSchedule`, `Payments`. Key relationship: one `Loan` has many scheduled `RepaymentSchedule` rows, and many actual `Payments` recorded against them.

### 🏥 Hospital Management System
Core entities: `Patients`, `Doctors`, `Appointments` (junction table between Patients and Doctors), `Prescriptions`, `Departments`. Key relationship: many-to-many between `Patients` and `Doctors`, resolved through `Appointments`.

### 🌍 Social Media Database Design
Core entities: `Users`, `Posts`, `Comments`, `Likes`, `Follows` (a self-referencing many-to-many junction table on `Users`). Key relationship: `Follows` links `Users` to other `Users`, similar in structure to the Employee/Manager self-join from Module 9.

**Interview Questions:**
1. In a banking schema, why must a fund transfer be wrapped in a transaction?
2. How would you model the many-to-many relationship between Patients and Doctors?
3. What table resolves the "who follows whom" relationship in a social media schema, and why does it need to self-reference the Users table?

---

## 🎯 What This Repository Builds Toward

- Designing normalized, scalable database schemas
- Writing optimized, well-reasoned SQL queries
- Understanding transactions, locking, and concurrency at a working level
- Reading and acting on `EXPLAIN` output for performance tuning
- Reasoning through real-world schema design across multiple domains
- Speaking confidently and accurately about all of the above in interviews

---

## 📚 Resources

- [MySQL Documentation](https://dev.mysql.com/doc/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- Practice platforms: LeetCode (Database), HackerRank (SQL), Mode SQL Tutorial

---

## 🔗 Related Work

- [SQL-Learning-Portfolio](../SQL-Learning-Portfolio) — a topic-by-topic SQL guide with a single running practice database
- [MySQL-Zero-to-Pro](../MySQL-Zero-to-Pro) — MySQL-specific tooling, architecture, and storage engine deep-dives
- [IT-Learning-Journal](https://github.com/patelYukta-24/IT-Learning-Journal) — Linux and DevOps self-study

---

## 🤝 Contribution

This is a personal learning repository, but corrections and suggestions are always welcome via issues.

---

<!-- ## 📄 License

This project is licensed under the [MIT License](LICENSE).

--- -->

<p align="center"><i>Beginner to pro, one module at a time — built honestly, module by module. 🗄️</i></p>




