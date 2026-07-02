# SQL Learning Guide

A topic-by-topic guide from SQL fundamentals to intermediate concepts. Every topic follows the same structure so it stays easy to review before interviews.

**Sample database used throughout this batch:** `Employee_Management`

```text
Departments
-----------
department_id (PK)
department_name
location

Employees
---------
employee_id (PK)
first_name
last_name
email
phone
hire_date
salary
department_id (FK -> Departments.department_id)
manager_id (FK -> Employees.employee_id, self-referencing)
```

---

## Table of Contents (This Batch)

1. [Introduction to Databases](#1-introduction-to-databases)
2. [RDBMS Concepts](#2-rdbms-concepts)
3. [SQL Basics](#3-sql-basics)
4. [SQL Syntax](#4-sql-syntax)
5. [Data Types](#5-data-types)
6. [Constraints](#6-constraints)

---

## 1. Introduction to Databases

### Introduction
Before writing a single SQL query, it's worth understanding what a database actually is and why almost every application — from a POS system to a banking app — relies on one.

### Definition
A **database** is an organized collection of structured data stored electronically, designed so that data can be efficiently stored, retrieved, updated, and managed.

### Why it is used
Applications need a reliable place to store data that:
- Survives after the application closes (persistence)
- Can be queried quickly, even with millions of records
- Can be accessed by multiple users/programs at once without corruption
- Can enforce rules about what data is allowed (e.g., no duplicate emails)

Storing data in flat files (like `.txt` or `.csv`) doesn't scale — there's no easy way to search, relate, or protect that data. Databases solve this.

### Syntax
Not applicable at this conceptual stage — no SQL syntax yet.

### Syntax Breakdown
N/A

### Parameters
N/A

### Real-world Example
A retail POS system needs to know: what items are in stock, what a transaction total was, and which employee processed it. All of this lives in a database so it can be looked up instantly and reported on later.

### Practical Example
```sql
-- A database is the container. A "table" inside it might look like this conceptually:
-- Employees table
-- employee_id | first_name | last_name | department_id
-- 1           | Aisha      | Khan      | 10
-- 2           | Raj        | Mehta     | 20
```

### Expected Output
N/A (conceptual topic — no query executed yet)

### Common Mistakes
- Confusing "database" with "table" — a database can contain many tables.
- Assuming a database is only for large companies — even small apps benefit from one.

### Best Practices
- Understand the problem a database solves before jumping into syntax.
- Think in terms of "what data do I need to store, and how is it related?" early on.

### Performance Tips (if applicable)
N/A — this becomes relevant once tables and indexes exist.

### Interview Questions
1. What is a database, in your own words?
2. Why not just store data in flat files like CSV or text files?
3. What's the difference between data and information in this context?

### Summary
A database is an organized system for storing and retrieving data reliably. It's the foundation everything else in this guide builds on.

---

## 2. RDBMS Concepts

### Introduction
Most SQL work happens inside a **Relational Database Management System (RDBMS)** — understanding this model is essential before writing queries.

### Definition
An **RDBMS** is software that manages relational databases — databases where data is organized into tables (relations) that can be linked to each other using keys.

### Why it is used
The relational model avoids storing the same data repeatedly (data redundancy) and instead links related data across tables. For example, an employee's department name doesn't need to be repeated in every employee row — it can be looked up via a `department_id`.

### Syntax
N/A — conceptual topic, though RDBMS is the environment where all following SQL syntax runs (e.g., MySQL, PostgreSQL, SQL Server, Oracle).

### Syntax Breakdown
N/A

### Parameters
N/A

### Real-world Example
An e-commerce platform has a `Customers` table and an `Orders` table. Instead of repeating customer details in every order row, `Orders` just stores a `customer_id` that links back to `Customers`. That link is the "relation."

### Practical Example
```sql
-- Departments table
-- department_id | department_name
-- 10            | IT Support
-- 20            | Sales

-- Employees table references Departments via department_id
-- employee_id | first_name | department_id
-- 1           | Aisha      | 10
-- 2           | Raj        | 20
```

### Expected Output
Conceptually: querying an employee's department name requires *joining* the two tables — covered in the Joins topic later in this guide.

### Common Mistakes
- Treating an RDBMS like a spreadsheet — thinking all data should live in one giant table.
- Not understanding that relationships (via keys) are what make the model powerful.

### Best Practices
- Break data into logical tables (departments, employees, orders, etc.) rather than one huge table.
- Always identify primary keys and foreign keys when designing tables.

### Performance Tips (if applicable)
Well-designed relationships (proper keys, no unnecessary duplication) make later queries and indexing far more efficient.

### Interview Questions
1. What does RDBMS stand for, and how is it different from a plain database?
2. What is a "relation" in the relational model?
3. Name a few popular RDBMS products.

### Summary
An RDBMS organizes data into related tables instead of one flat structure, which reduces redundancy and makes data easier to manage and query correctly.

---

## 3. SQL Basics

### Introduction
SQL is the language used to talk to a relational database — this section introduces what SQL actually is and the categories of commands within it.

### Definition
**SQL (Structured Query Language)** is a standard language used to create, read, update, and delete data in a relational database, as well as to define and manage the structure of that data.

### Why it is used
Without SQL, there'd be no standard way to ask a database for data ("show me all employees hired after 2023") or to change it ("update this employee's salary"). SQL gives a consistent syntax that (mostly) works across different database systems.

### Syntax
SQL commands are grouped into categories:

```text
DDL  (Data Definition Language)   -> CREATE, ALTER, DROP, TRUNCATE
DML  (Data Manipulation Language) -> INSERT, UPDATE, DELETE
DQL  (Data Query Language)        -> SELECT
DCL  (Data Control Language)      -> GRANT, REVOKE
TCL  (Transaction Control Language) -> COMMIT, ROLLBACK, SAVEPOINT
```

### Syntax Breakdown
- **DDL** — defines/changes structure (tables, schemas)
- **DML** — changes the data itself
- **DQL** — retrieves data (some texts group this under DML)
- **DCL** — controls access/permissions
- **TCL** — manages transactions

### Parameters
N/A — this is a categorization, not a single command.

### Real-world Example
A database administrator uses DDL to create a new `Employees` table, a support engineer uses DML to insert or fix a record, and a report analyst uses DQL to pull a sales summary.

### Practical Example
```sql
-- DDL example
CREATE TABLE Employees (employee_id INT PRIMARY KEY);

-- DML example
INSERT INTO Employees (employee_id) VALUES (1);

-- DQL example
SELECT * FROM Employees;
```

### Expected Output
```text
employee_id
------------
1
```

### Common Mistakes
- Assuming SQL syntax is 100% identical across MySQL, PostgreSQL, SQL Server, and Oracle — there are dialect differences (covered where relevant).
- Mixing up DDL and DML — e.g., trying to "insert" a column instead of using `ALTER TABLE`.

### Best Practices
- Learn the command categories early — it makes the rest of SQL much easier to organize mentally.
- Get comfortable identifying whether a task needs DDL, DML, or DQL before writing the query.

### Performance Tips (if applicable)
N/A at this introductory stage.

### Interview Questions
1. What does SQL stand for?
2. What's the difference between DDL and DML? Give one example of each.
3. Is `SELECT` part of DML or its own category? (Answer: often classified separately as DQL, though some group it under DML.)

### Summary
SQL is the standard language for interacting with relational databases, organized into command categories (DDL, DML, DQL, DCL, TCL) based on what they do.

---

## 4. SQL Syntax

### Introduction
Before writing real queries, it helps to understand the general shape and rules of SQL syntax.

### Definition
**SQL syntax** refers to the set of rules that govern how SQL statements must be written so the database can correctly interpret and execute them.

### Why it is used
Like any language, SQL has grammar rules. Understanding them prevents errors and makes queries easier to read and maintain — especially important when working in a team or revisiting old code.

### Syntax
```sql
SELECT column1, column2
FROM table_name
WHERE condition
ORDER BY column1;
```

### Syntax Breakdown
- `SELECT` — specifies which columns to retrieve
- `FROM` — specifies the table to query
- `WHERE` — filters rows based on a condition (optional)
- `ORDER BY` — sorts the result (optional)
- Statements end with a semicolon `;`

### Parameters
- `column1, column2` — the columns you want returned
- `table_name` — the table being queried
- `condition` — a Boolean expression used to filter rows

### Real-world Example
An HR system needs to list all employees in the IT department, sorted by hire date — this is a single, readable SQL statement.

### Practical Example
```sql
SELECT first_name, last_name, hire_date
FROM Employees
WHERE department_id = 10
ORDER BY hire_date;
```

### Expected Output
```text
first_name | last_name | hire_date
-----------|-----------|------------
Aisha      | Khan      | 2023-02-10
Neha       | Verma     | 2024-06-01
```

### Common Mistakes
- Forgetting the semicolon at the end of a statement (some tools require it).
- Writing `WHERE` before `FROM`, which breaks the required clause order.
- Case-sensitivity confusion — keywords are usually case-insensitive, but string values and some identifiers may be case-sensitive depending on the database.

### Best Practices
- Write SQL keywords in UPPERCASE and identifiers (table/column names) in lowercase or snake_case for readability.
- Keep one clause per line for longer queries.
- Use consistent indentation.

### Performance Tips (if applicable)
Clean, readable syntax doesn't directly affect performance, but it reduces the chance of writing inefficient or incorrect logic by mistake.

### Interview Questions
1. What is the correct clause order in a basic SELECT statement?
2. Why might a query fail even if the logic is correct?
3. Is SQL case-sensitive?

### Summary
SQL syntax follows a predictable structure (SELECT → FROM → WHERE → ORDER BY, and beyond). Getting comfortable with this shape early makes every future topic easier to absorb.

---

## 5. Data Types

### Introduction
Every column in a table must have a defined data type — this determines what kind of data it can store and how it behaves.

### Definition
A **data type** specifies the kind of value a column can hold (e.g., number, text, date) and constrains how that data is stored and processed by the database.

### Why it is used
Data types enforce consistency (you can't accidentally store text in a salary column), optimize storage, and enable correct sorting/filtering (e.g., comparing dates properly instead of as plain text).

### Syntax
```sql
column_name DATA_TYPE
```

### Syntax Breakdown
Common data type categories:

| Category | Examples | Use Case |
|---|---|---|
| Integer | `INT`, `SMALLINT`, `BIGINT` | IDs, counts |
| Decimal | `DECIMAL(p,s)`, `NUMERIC`, `FLOAT` | Salaries, prices |
| Character | `CHAR(n)`, `VARCHAR(n)` | Names, emails |
| Date/Time | `DATE`, `DATETIME`, `TIMESTAMP` | Hire dates, order dates |
| Boolean | `BOOLEAN` / `BIT` | Flags (active/inactive) |

### Parameters
- `n` in `VARCHAR(n)` / `CHAR(n)` — maximum character length
- `p, s` in `DECIMAL(p, s)` — precision (total digits) and scale (digits after the decimal point)

### Real-world Example
An `Employees` table stores `salary` as `DECIMAL(10,2)` to correctly represent currency (e.g., 55000.00) without floating-point rounding issues, and `hire_date` as `DATE` so it can be sorted and filtered chronologically.

### Practical Example
```sql
CREATE TABLE Employees (
    employee_id   INT PRIMARY KEY,
    first_name    VARCHAR(50),
    last_name     VARCHAR(50),
    email         VARCHAR(100),
    hire_date     DATE,
    salary        DECIMAL(10,2),
    department_id INT
);
```

### Expected Output
```text
Table "Employees" created with typed columns.
```

### Common Mistakes
- Using `FLOAT` for currency, which can cause rounding errors — `DECIMAL` is safer for money.
- Choosing `VARCHAR(255)` everywhere out of habit instead of a sensible length.
- Storing dates as `VARCHAR` instead of a proper `DATE`/`DATETIME` type, which breaks date-based sorting and filtering.

### Best Practices
- Match the data type to the real-world meaning of the data (money → `DECIMAL`, dates → `DATE`).
- Choose realistic length limits for `VARCHAR` rather than always maxing out.
- Be consistent with data types for columns that will be joined together (e.g., both `employee_id` columns should be `INT`).

### Performance Tips (if applicable)
Smaller, well-chosen data types (e.g., `SMALLINT` instead of `BIGINT` where appropriate) reduce storage size and can improve query and index performance at scale.

### Interview Questions
1. Why would you use `DECIMAL` instead of `FLOAT` for salary or price columns?
2. What's the difference between `CHAR` and `VARCHAR`?
3. Why is it a bad idea to store dates as plain text?

### Summary
Data types define what kind of value each column can hold. Choosing the right type keeps data accurate, consistent, and efficient to store and query.

---

## 6. Constraints

### Introduction
Constraints are rules applied to columns that keep data accurate and reliable — they're what stop bad data from ever entering a table.

### Definition
A **constraint** is a rule enforced on a column (or set of columns) that restricts the type of data that can be inserted or updated.

### Why it is used
Without constraints, nothing stops duplicate IDs, missing required fields, or an employee being assigned to a department that doesn't exist. Constraints protect data integrity automatically, at the database level.

### Syntax
```sql
CREATE TABLE table_name (
    column_name DATA_TYPE CONSTRAINT_TYPE,
    ...
);
```

### Syntax Breakdown
Common constraint types:

| Constraint | Purpose |
|---|---|
| `PRIMARY KEY` | Uniquely identifies each row |
| `FOREIGN KEY` | Links a column to another table's primary key |
| `NOT NULL` | Column cannot be empty |
| `UNIQUE` | No duplicate values allowed |
| `CHECK` | Value must satisfy a condition |
| `DEFAULT` | Provides a default value if none is given |

### Parameters
- `CONSTRAINT_TYPE` — one or more of the constraint keywords above, applied inline or as a separate `CONSTRAINT` clause.

### Real-world Example
An HR system should never allow two employees to share the same `employee_id`, and every employee must have a `first_name`. A `department_id` on the Employees table should only reference a department that actually exists in the Departments table.

### Practical Example
```sql
CREATE TABLE Departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    employee_id   INT PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    email         VARCHAR(100) UNIQUE,
    salary        DECIMAL(10,2) CHECK (salary > 0),
    department_id INT,
    hire_date     DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);
```

### Expected Output
```text
Table "Departments" created.
Table "Employees" created with PRIMARY KEY, NOT NULL, UNIQUE, CHECK, DEFAULT, and FOREIGN KEY constraints.
```

### Common Mistakes
- Forgetting `NOT NULL` on columns that should always have a value.
- Creating a foreign key that references a table which doesn't exist yet, or in the wrong order.
- Assuming `UNIQUE` and `PRIMARY KEY` are the same — a table can have only one primary key but multiple unique constraints, and unlike primary keys, unique columns can generally allow one `NULL` (behavior varies slightly by database).

### Best Practices
- Always define a primary key for every table.
- Use foreign keys to enforce real relationships instead of relying on application code alone.
- Add `CHECK` constraints for simple business rules (e.g., salary must be positive) rather than validating only in application code.

### Performance Tips (if applicable)
Primary keys and unique constraints are automatically indexed in most RDBMS systems, which speeds up lookups — but foreign keys can slightly slow down inserts/updates due to constraint checking, which is a worthwhile trade-off for data integrity.

### Interview Questions
1. What's the difference between `PRIMARY KEY` and `UNIQUE`?
2. What happens if you try to insert a row that violates a `FOREIGN KEY` constraint?
3. Can a table have more than one `NOT NULL` column? More than one primary key?

### Summary
Constraints enforce data integrity rules directly in the database — primary keys, foreign keys, `NOT NULL`, `UNIQUE`, `CHECK`, and `DEFAULT` are the core tools for making sure only valid data gets stored.

---

*Continued in the next batch: CREATE DATABASE, CREATE TABLE, ALTER, DROP, TRUNCATE, and the DML commands (INSERT, UPDATE, DELETE).*
