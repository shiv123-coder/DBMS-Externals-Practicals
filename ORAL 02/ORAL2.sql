-- Create Database
CREATE DATABASE DBO2;
USE DBO2;

-- 1. Employee Table
CREATE TABLE employee (
    employee_name VARCHAR(100) PRIMARY KEY,
    street        VARCHAR(100),
    city          VARCHAR(50)
);

-- 2. Works Table
CREATE TABLE works (
    employee_name VARCHAR(100),
    company_name  VARCHAR(100),
    salary        DECIMAL(10, 2),
    FOREIGN KEY (employee_name) REFERENCES employee(employee_name)
);

-- 3. Company Table
CREATE TABLE company (
    company_name  VARCHAR(100) PRIMARY KEY,
    city          VARCHAR(50)
);

-- 4. Manages Table
CREATE TABLE manages (
    employee_name VARCHAR(100),
    manager_name  VARCHAR(100),
    FOREIGN KEY (employee_name) REFERENCES employee(employee_name)
);


-- Insert Sample Data

INSERT INTO employee VALUES
('John Smith',   '10 Main St',   'New York'),
('Jane Doe',     '22 Park Ave',  'Chicago'),
('Robert King',  '77 River Rd',  'Dallas'),
('Emily Davis',  '89 Lake View', 'New York'),
('Michael Brown','50 Pine St',   'Chicago');

INSERT INTO company VALUES
('First Bank Corporation', 'New York'),
('Small Bank Corporation', 'Chicago'),
('National Finance Ltd',   'Dallas'),
('Secure Savings',         'New York');

INSERT INTO works VALUES
('John Smith',   'First Bank Corporation', 12000.00),
('Jane Doe',     'Small Bank Corporation', 9500.00),
('Robert King',  'National Finance Ltd',   14000.00),
('Emily Davis',  'First Bank Corporation', 10500.00),
('Michael Brown','Secure Savings',         8000.00);

INSERT INTO manages VALUES
('John Smith',   'Robert King'),
('Jane Doe',     'Emily Davis'),
('Robert King',  'Michael Brown'),
('Emily Davis',  'Robert King'),
('Michael Brown','Jane Doe');

-- SQL QUERIES

-- 1. Find the names of all employees who work for First Bank Corporation.
SELECT employee_name
FROM works
WHERE company_name = 'First Bank Corporation';

-- 2. Find all employees who do not work for First Bank Corporation.
SELECT employee_name
FROM works
WHERE company_name <> 'First Bank Corporation';

-- 3. Find the company that has most employees.
SELECT company_name
FROM works
GROUP BY company_name
ORDER BY COUNT(employee_name) DESC
LIMIT 1;

-- 4. Find all companies located in every city in which Small Bank Corporation is located.
SELECT company_name
FROM company
WHERE city IN (
    SELECT city
    FROM company
    WHERE company_name = 'Small Bank Corporation'
);

-- 5. Find details of employees having salary greater than 10,000.
SELECT e.*
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
WHERE w.salary > 10000;

-- 6. Update salary of all employees who work for First Bank Corporation by 10%.
UPDATE works
SET salary = salary * 1.10
WHERE company_name = 'First Bank Corporation';

-- 7. Find employees and their managers.
SELECT employee_name, manager_name
FROM manages;

-- 8. Find the names, street and cities of all employees who work for
--    First Bank Corporation and earn more than 10,000.
SELECT e.employee_name, e.street, e.city
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
WHERE w.company_name = 'First Bank Corporation'
  AND w.salary > 10000;

-- 9. Find those companies whose employees earn a higher salary, on average,
--    than the average salary at First Bank Corporation.
SELECT company_name
FROM works
GROUP BY company_name
HAVING AVG(salary) > (
    SELECT AVG(salary)
    FROM works
    WHERE company_name = 'First Bank Corporation'
);


-- SHORT EXPLANATION OF FUNCTIONS AND CLAUSES USED

-- AVG()   → Calculates the average of a numeric column.
-- COUNT() → Returns the total number of rows or items.
-- GROUP BY → Groups rows having the same values into summary rows for aggregate functions.
-- HAVING → Applies conditions to groups (used after GROUP BY).
-- ORDER BY → Sorts query results in ascending (ASC) or descending (DESC) order.
-- LIMIT → Restricts the number of rows returned by a query.
-- WHERE → Filters rows based on a specified condition.
-- IN → Tests whether a value matches any value in a list or subquery.
-- <> → Means “not equal to”; used for excluding values.
-- JOIN → Combines data from multiple tables using related columns.
-- UPDATE ... SET → Modifies existing rows in a table.
-- PRIMARY KEY / FOREIGN KEY → Maintain data integrity and define table relationships.
-- Subquery → A query inside another query (used in HAVING and IN clauses).