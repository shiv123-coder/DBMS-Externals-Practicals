CREATE DATABASE IF NOT EXISTS DBO8;
USE DBO8;

-- TABLE CREATION
CREATE TABLE Employee (
    emp_no INT PRIMARY KEY,
    name VARCHAR(50),
    skill VARCHAR(30),
    pay_rate DECIMAL(10,2)
);

CREATE TABLE Position (
    posting_no INT PRIMARY KEY,
    skill VARCHAR(30)
);

CREATE TABLE Duty_allocation (
    posting_no INT,
    emp_no INT,
    day DATE,
    shift VARCHAR(20),
    FOREIGN KEY (posting_no) REFERENCES Position(posting_no),
    FOREIGN KEY (emp_no) REFERENCES Employee(emp_no)
);

INSERT INTO Employee VALUES
(123459, 'John', 'Chef', 500.00),
(123460, 'Mary', 'Waiter', 300.00),
(123461, 'XYZ', 'Chef', 450.00),
(123462, 'Alice', 'Chef', 480.00),
(123463, 'Bob', 'Cleaner', 250.00);

INSERT INTO Position VALUES
(1, 'Chef'),
(2, 'Waiter'),
(3, 'Cleaner');

INSERT INTO Duty_allocation VALUES
(1, 123461, '1986-04-05', 'Morning'),
(1, 123461, '1986-04-07', 'Evening'),
(2, 123460, '1986-04-05', 'Evening'),
(3, 123463, '1986-04-05', 'Morning'),
(1, 123462, '1986-04-05', 'Night');

-- 1️⃣ Get the duty allocation details for emp_no 123461 for April 1986
SELECT * 
FROM Duty_allocation
WHERE emp_no = 123461 
  AND day BETWEEN '1986-04-01' AND '1986-04-30';


-- 2️⃣ Find the shift details for Employee ‘XYZ’

SELECT d.shift, d.day, d.posting_no
FROM Duty_allocation d
JOIN Employee e ON d.emp_no = e.emp_no
WHERE e.name = 'XYZ';


-- 3️⃣ Get employees whose pay rate ≥ pay rate of employee ‘XYZ’
SELECT * 
FROM Employee
WHERE pay_rate >= (
    SELECT pay_rate FROM Employee WHERE name = 'XYZ'
);


-- 4️⃣ Names & pay rates of employees (emp_no < 123460)
-- whose rate > at least one employee (emp_no ≥ 123460)

SELECT name, pay_rate
FROM Employee
WHERE emp_no < 123460
  AND pay_rate > (SELECT MIN(pay_rate) FROM Employee WHERE emp_no >= 123460);


-- 5️⃣ Names of employees assigned to ALL positions requiring 'Chef' skill
SELECT e.name
FROM Employee e
WHERE e.skill = 'Chef'
  AND NOT EXISTS (
      SELECT * FROM Position p
      WHERE p.skill = 'Chef'
      AND NOT EXISTS (
          SELECT * FROM Duty_allocation d
          WHERE d.emp_no = e.emp_no AND d.posting_no = p.posting_no
      )
  );


-- 6️⃣ Employees with the lowest pay rate
SELECT * 
FROM Employee
WHERE pay_rate = (SELECT MIN(pay_rate) FROM Employee);


-- 7️⃣ Employee numbers of employees working on ≥ 2 dates
SELECT emp_no
FROM Duty_allocation
GROUP BY emp_no
HAVING COUNT(DISTINCT day) >= 2;


-- 8️⃣ Names of employees with skill 'Chef' who are assigned a duty
SELECT DISTINCT e.name
FROM Employee e
JOIN Duty_allocation d ON e.emp_no = d.emp_no
WHERE e.skill = 'Chef';


-- 9️⃣ List of employees not assigned any duty
SELECT name 
FROM Employee 
WHERE emp_no NOT IN (SELECT emp_no FROM Duty_allocation);

-- 💡 Alternative (LEFT JOIN)
-- SELECT e.name
-- FROM Employee e
-- LEFT JOIN Duty_allocation d ON e.emp_no = d.emp_no
-- WHERE d.emp_no IS NULL;


-- 🔟 Count of different employees on each shift
SELECT shift, COUNT(DISTINCT emp_no) AS total_employees
FROM Duty_allocation
GROUP BY shift;
