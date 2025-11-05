CREATE DATABASE DBO7;
USE DBO7;

-- TABLE CREATION
CREATE TABLE Project (
    Project_id VARCHAR(10) PRIMARY KEY,
    Proj_name VARCHAR(50),
    Chief_arch VARCHAR(50)
);

CREATE TABLE Employee (
    Emp_id INT PRIMARY KEY,
    Emp_name VARCHAR(50)
);

CREATE TABLE Assigned_To (
    Project_id VARCHAR(10),
    Emp_id INT,
    PRIMARY KEY (Project_id, Emp_id),
    FOREIGN KEY (Project_id) REFERENCES Project(Project_id),
    FOREIGN KEY (Emp_id) REFERENCES Employee(Emp_id)
);

-- SAMPLE DATA 
INSERT INTO Project VALUES
('C353', 'Database', 'Mr. Allen'),
('C354', 'AI System', 'Ms. Grace'),
('C453', 'Web Portal', 'Mr. John');

INSERT INTO Employee VALUES
(101, 'Alice'),
(102, 'Bob'),
(103, 'Charlie'),
(104, 'David'),
(105, 'Emma');

INSERT INTO Assigned_To VALUES
('C353', 101),
('C353', 102),
('C353', 104),
('C354', 102),
('C354', 103),
('C453', 105);

-- 1️⃣ Get the details of employees working on project C353

-- ✅ Simple query (Best for exam)
SELECT e.* 
FROM Employee e
JOIN Assigned_To a ON e.Emp_id = a.Emp_id
WHERE a.Project_id = 'C353';

-- 💡 Alternative (using subquery)
--SELECT * 
--FROM Employee 
--WHERE Emp_id IN (SELECT Emp_id FROM Assigned_To WHERE Project_id = 'C353');


-- 2️⃣ Get employee numbers of employees working on project C353

-- ✅ Simple version
SELECT Emp_id 
FROM Assigned_To 
WHERE Project_id = 'C353';

 -- 💡 Alternative (distinct version if duplicates possible)
-- SELECT DISTINCT Emp_id 
-- FROM Assigned_To 
-- WHERE Project_id = 'C353';


-- 3️⃣ Obtain details of employees working on 'Database' project

-- ✅ Simple join query
SELECT e.* 
FROM Employee e
JOIN Assigned_To a ON e.Emp_id = a.Emp_id
JOIN Project p ON a.Project_id = p.Project_id
WHERE p.Proj_name = 'Database';

 -- 💡 Alternative (using nested subquery)
-- SELECT * 
-- FROM Employee 
-- WHERE Emp_id IN (
--     SELECT Emp_id FROM Assigned_To 
--     WHERE Project_id = (
--         SELECT Project_id FROM Project WHERE Proj_name = 'Database'
--     )
-- );


-- 4️⃣ Get details of employees working on both C353 and C354

-- ✅ Simple version using IN (easy and readable)
-- SELECT * 
-- FROM Employee 
-- WHERE Emp_id IN (SELECT Emp_id FROM Assigned_To WHERE Project_id = 'C353')
--   AND Emp_id IN (SELECT Emp_id FROM Assigned_To WHERE Project_id = 'C354');

-- -- 💡 Alternative (self join on Assigned_To)
SELECT e.* 
FROM Employee e
JOIN Assigned_To a1 ON e.Emp_id = a1.Emp_id AND a1.Project_id = 'C353'
JOIN Assigned_To a2 ON e.Emp_id = a2.Emp_id AND a2.Project_id = 'C354';


-- 5️⃣ Get employee numbers of employees who do NOT work on project C453

-- ✅ Simple version
SELECT Emp_id 
FROM Employee 
WHERE Emp_id NOT IN (SELECT Emp_id FROM Assigned_To WHERE Project_id = 'C453');

-- 💡 Alternative (using LEFT JOIN and IS NULL)
-- SELECT e.Emp_id 
-- FROM Employee e
-- LEFT JOIN Assigned_To a ON e.Emp_id = a.Emp_id AND a.Project_id = 'C453'
-- WHERE a.Emp_id IS NULL;
