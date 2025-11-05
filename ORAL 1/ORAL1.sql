-- Create Database
CREATE DATABASE DBO1;

-- Use the Database
USE DBO1;

-- Create Department Table
CREATE TABLE dept(
    deptno INT PRIMARY KEY,
    deptname VARCHAR(30),
    location VARCHAR(30)
);

-- Create Employee Table
CREATE TABLE emp(
    eno INT PRIMARY KEY,
    ename VARCHAR(30),
    job VARCHAR(20),
    hiredate DATE,
    salary DECIMAL(10,2),
    commission DECIMAL(10,2),
    deptno INT,
    FOREIGN KEY (deptno) REFERENCES dept(deptno)
);

-- Insert Data into dept Table
INSERT INTO dept VALUES
(10, 'Accounts', 'Pune'),
(20, 'Sales', 'Mumbai'),
(30, 'Dev', 'Bangalore');

-- Insert Data into emp Table
INSERT INTO emp VALUES
(101, 'Isha', 'manager', '1980-05-17', 60000, 5000, 10),
(102, 'Imran', 'salesman', '1981-07-10', 35000, 3000, 20),
(103, 'John', 'clerk', '1982-01-15', 20000, NULL, 10),
(104, 'Irene', 'salesman', '1980-09-20', 40000, 2000, 20),
(105, 'Karan', 'developer', '1983-02-12', 45000, NULL, 30),
(106, 'Sima', 'analyst', '1981-03-25', 55000, 2500, 10),
(107, 'Ravi', 'salesman', '1982-10-10', 38000, 1500, 20),
(108, 'Ishita', 'developer', '1981-09-10', 47000, NULL, 30);

-- 1. List the maximum salary paid to salesman
SELECT MAX(salary) AS Max_Salary
FROM emp
WHERE job = 'salesman';

-- 2. List name of emp whose name start with 'I'
SELECT ename
FROM emp
WHERE ename LIKE 'I%';

-- 3. List details of emp who have joined before '30-sept-81'
SELECT *
FROM emp
WHERE hiredate < '1981-09-30';

-- 4. List the emp details in the descending order of their basic salary
SELECT *
FROM emp
ORDER BY salary DESC;

-- 5. List of no. of emp & avg salary for emp in the dept no '20'
SELECT COUNT(*) AS No_of_Employees,
       AVG(salary) AS Avg_Salary
FROM emp
WHERE deptno = 20;

-- 6. List the avg salary, minimum salary of the emp hiredatewise for dept no '10'
SELECT hiredate,
       AVG(salary) AS Avg_Salary,
       MIN(salary) AS Min_Salary
FROM emp
WHERE deptno = 10
GROUP BY hiredate;

-- 7. List emp name and its department
SELECT e.ename, d.deptname
FROM emp e
JOIN dept d
ON e.deptno = d.deptno;

-- 8. List total salary paid to each department
SELECT d.deptname,
       SUM(e.salary) AS Total_Salary
FROM emp e
JOIN dept d
ON e.deptno = d.deptno
GROUP BY d.deptname;

-- 9. List details of employee working in 'Dev' department
SELECT e.*
FROM emp e
JOIN dept d
ON e.deptno = d.deptno
WHERE d.deptname = 'Dev';

-- 10. Update salary of all employees in deptno 10 by 5 %
UPDATE emp
SET salary = salary + (salary * 0.05)
WHERE deptno = 10;

-- View updated salary
SELECT * FROM emp WHERE deptno = 10;


-- SHORT EXPLANATION OF FUNCTIONS AND CLAUSES USED

-- MAX()  → Returns the maximum value in a column.
-- MIN()  → Returns the minimum value in a column.
-- AVG()  → Calculates the average of numeric values.
-- SUM()  → Adds up all numeric values.
-- COUNT() → Counts number of rows that match a condition.
-- LIKE  → Used with wildcards for pattern matching (e.g., 'I%').
-- WHERE → Filters records based on specified conditions.
-- ORDER BY → Sorts results in ascending or descending order.
-- GROUP BY → Groups rows to apply aggregate functions (e.g., AVG, SUM).
-- JOIN → Combines data from two tables using a related column.
-- UPDATE ... SET → Modifies existing records in a table.
-- PRIMARY KEY / FOREIGN KEY → Maintain data integrity and table relationships.