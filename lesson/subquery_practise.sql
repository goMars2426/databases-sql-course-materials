-- Complete SQL Subquery Example File
-- ===================================
create database subquery_examples;
use subquery_examples;

-- Clean up if tables already exist
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

-- Step 1: Create Two Tables
-- =========================

-- Create Employees table
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2)
);

-- Create Departments table
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    budget DECIMAL(12,2)
);

-- Step 2: Insert Sample Data
-- ==========================

-- Insert into Departments
INSERT INTO Departments VALUES 
(1, 'IT', 100000),
(2, 'Sales', 80000),
(3, 'HR', 60000);

-- Insert into Employees
INSERT INTO Employees VALUES 
(1, 'Alice Johnson', 1, 75000),
(2, 'Bob Smith', 1, 82000),
(3, 'Carol Davis', 2, 65000),
(4, 'David Wilson', 2, 58000),
(5, 'Eva Brown', 3, 55000),
(6, 'Frank Miller', 1, 90000);

-- Step 3: Verify Our Data
-- =======================

SELECT * FROM Employees;

SELECT * FROM Departments;

-- Step 4: Subquery Examples
-- =========================

-- Example 1: Subquery in WHERE clause (Single Value)
-- Find employees who earn more than the average salary
SELECT 'Example 1: Employees earning more than average salary' as description;
SELECT name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);

-- Example 2: Subquery with IN operator (Multiple Values)
-- Find employees in departments with budget over $70,000
SELECT name, department_id
FROM Employees
WHERE department_id IN (
    SELECT department_id 
    FROM Departments 
    WHERE budget > 70000
);

-- Example 3: Correlated Subquery
-- Find employees who earn more than the average in their department
SELECT e1.name, e1.salary, e1.department_id
FROM Employees e1
WHERE e1.salary > (
    SELECT AVG(e2.salary)
    FROM Employees e2
    WHERE e2.department_id = e1.department_id
);

-- Example 4: Subquery in SELECT clause
-- Show each employee's salary and how it compares to department average
SELECT 
    name,
    salary,
    department_id,
    (SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id = e1.department_id) as dept_avg_salary
FROM Employees e1;

-- Example 5: Subquery with EXISTS
-- Find departments that have at least one employee earning over $80,000
SELECT department_name
FROM Departments d
WHERE EXISTS (
    SELECT 1 
    FROM Employees e 
    WHERE e.department_id = d.department_id 
    AND e.salary > 80000
);

-- Example 6: Practice Exercise Solution
-- Find the department with the highest budget using a subquery
SELECT 'Example 6: Department with highest budget' as description;
SELECT department_name, budget
FROM Departments 
WHERE budget = (SELECT MAX(budget) FROM Departments);

-- Example 7: Multiple conditions with subqueries
-- Find employees who earn more than company average AND work in high-budget departments
SELECT e.name, e.salary, d.department_name
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
WHERE e.salary > (SELECT AVG(salary) FROM Employees)
AND d.department_id IN (SELECT department_id FROM Departments WHERE budget > 70000);
