/*
====================================================================
SQL PRACTICE FILE
Personal learning practice — not production code.
Building up section by section alongside SQL_Learning_Guide.md
====================================================================
*/

/*
====================================================================
SECTION 01 : DATABASE CREATION
Database used: Employee_Management
====================================================================
*/

-- Create a new database for practice
CREATE DATABASE Employee_Management;

-- Switch to the database (MySQL syntax; PostgreSQL uses \c Employee_Management in psql)
USE Employee_Management;

-- Drop the database (commented out on purpose — destructive, only run intentionally)
-- DROP DATABASE Employee_Management;


/*
====================================================================
SECTION 02 : TABLE CREATION + CONSTRAINTS
====================================================================
*/

-- Departments table: parent table, referenced by Employees
CREATE TABLE Departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    location        VARCHAR(50)
);

-- Employees table: child table, references Departments via department_id
-- Also self-references itself via manager_id (an employee's manager is also an employee)
CREATE TABLE Employees (
    employee_id   INT PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    email         VARCHAR(100) UNIQUE,
    phone         VARCHAR(20),
    hire_date     DATE DEFAULT CURRENT_DATE,
    salary        DECIMAL(10,2) CHECK (salary > 0),
    department_id INT,
    manager_id    INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (manager_id) REFERENCES Employees(employee_id)
);


/*
====================================================================
SECTION 03 : SAMPLE DATA (INSERT)
====================================================================
*/

-- Populate Departments first (parent table must exist before Employees references it)
INSERT INTO Departments (department_id, department_name, location) VALUES
(10, 'IT Support',   'Surat'),
(20, 'Sales',         'Mumbai'),
(30, 'HR',            'Surat'),
(40, 'Finance',       'Ahmedabad');

-- Populate Employees
-- Note: manager_id is NULL for employees who have no manager (e.g., top-level roles)
INSERT INTO Employees (employee_id, first_name, last_name, email, phone, hire_date, salary, department_id, manager_id) VALUES
(1, 'Aisha',  'Khan',    'aisha.khan@example.com',   '9000000001', '2022-01-15', 65000.00, 10, NULL),
(2, 'Raj',    'Mehta',   'raj.mehta@example.com',    '9000000002', '2022-03-10', 52000.00, 20, NULL),
(3, 'Neha',   'Verma',   'neha.verma@example.com',   '9000000003', '2023-06-01', 48000.00, 10, 1),
(4, 'Karan',  'Shah',    'karan.shah@example.com',   '9000000004', '2023-08-21', 55000.00, 20, 2),
(5, 'Priya',  'Nair',    'priya.nair@example.com',   '9000000005', '2024-02-14', 60000.00, 30, NULL),
(6, 'Vikram', 'Rao',     'vikram.rao@example.com',   '9000000006', '2024-05-30', 47000.00, 40, NULL),
(7, 'Sneha',  'Joshi',   'sneha.joshi@example.com',  '9000000007', '2024-07-19', 51000.00, 10, 1),
(8, 'Arjun',  'Patel',   'arjun.patel@example.com',  '9000000008', '2025-01-05', 49000.00, 20, 2);


-- Quick sanity check: view all data inserted so far
SELECT * FROM Departments;
SELECT * FROM Employees;


/*
====================================================================
SECTION 04 : ALTER TABLE EXAMPLES
====================================================================
*/

-- Add a new column to track employment status
ALTER TABLE Employees
ADD COLUMN employment_status VARCHAR(20) DEFAULT 'Active';

-- Modify a column's data type / size (syntax varies slightly by database)
-- MySQL:
ALTER TABLE Employees
MODIFY COLUMN phone VARCHAR(25);

-- PostgreSQL equivalent (commented — kept here for reference since syntax differs):
-- ALTER TABLE Employees ALTER COLUMN phone TYPE VARCHAR(25);

-- Rename a column (MySQL 8+ / PostgreSQL)
ALTER TABLE Employees
RENAME COLUMN phone TO contact_number;

-- Drop a column
ALTER TABLE Employees
DROP COLUMN employment_status;


/*
====================================================================
SECTION 05 : TRUNCATE vs DELETE vs DROP (concept demo — read before running)
====================================================================
*/

-- TRUNCATE removes ALL rows instantly and resets identity/auto-increment counters,
-- but cannot be filtered with WHERE and is harder to roll back in some databases.
-- TRUNCATE TABLE Employees;   -- commented out intentionally: destructive

-- DELETE removes rows and CAN be filtered — safer for partial cleanup.
-- DELETE FROM Employees WHERE employee_id = 8;   -- commented out intentionally

-- DROP removes the entire table structure AND its data permanently.
-- DROP TABLE Employees;   -- commented out intentionally: irreversible


/*
====================================================================
SECTION 06 : PRACTICE EXERCISES (Fundamentals)
====================================================================

1. Create a `Departments` table with a UNIQUE constraint on department_name.
   -> Try inserting two departments with the same name and observe the error.

2. Create an `Employees` table with a CHECK constraint ensuring salary > 0.
   -> Try inserting a negative salary and observe the error.

3. Add a new column `date_of_birth` (DATE) to the Employees table using ALTER TABLE.

4. Write the correct DROP statement to remove the `date_of_birth` column again.

5. Explain (in a comment) the difference between TRUNCATE and DELETE for this
   Employees table, without running either.
*/


/*
====================================================================
SECTION 07 : CHALLENGE QUESTIONS (Fundamentals)
====================================================================

1. Why must the Departments table be created and populated before Employees,
   given the current schema?

2. What error would you expect if you tried to insert an employee with a
   department_id that doesn't exist in Departments?

3. If `manager_id` references `Employees.employee_id` (a self-reference),
   how does the very first employee (with no manager) get inserted successfully?
*/
