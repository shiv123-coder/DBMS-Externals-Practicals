-- ==========================================================
-- Q.17 (c)
-- Write a PL/SQL block using PARAMETERIZED CURSOR:
-- Consider EMP(e_no, d_no, salary)
-- Department-wise average salary should be inserted into 
-- new table dept_salary(d_no, avg_salary).
-- ==========================================================

CREATE DATABASE DBO17C;
USE DBO17C;

-- Create employee table
CREATE TABLE EMP (
    e_no INT PRIMARY KEY,
    d_no INT,
    salary DECIMAL(10,2)
);

-- Insert sample data
INSERT INTO EMP VALUES
(1, 10, 20000),
(2, 10, 30000),
(3, 20, 15000),
(4, 20, 18000),
(5, 30, 50000);

-- Create department salary summary table
CREATE TABLE dept_salary (
    d_no INT,
    avg_salary DECIMAL(10,2)
);

-- Procedure with parameterized cursor
DELIMITER //

CREATE PROCEDURE Dept_AvgSalary()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE dep INT;
    DECLARE avg_sal DECIMAL(10,2);

    -- Cursor to iterate department numbers
    DECLARE cur CURSOR FOR SELECT DISTINCT d_no FROM EMP;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;

    dept_loop: LOOP
        FETCH cur INTO dep;
        IF done = 1 THEN 
            LEAVE dept_loop;
        END IF;

        -- Calculate average salary for each department
        SELECT AVG(salary) INTO avg_sal FROM EMP WHERE d_no = dep;

        -- Insert into dept_salary
        INSERT INTO dept_salary VALUES (dep, avg_sal);
    END LOOP;

    CLOSE cur;
    SELECT 'Department-wise average salary calculated successfully.' AS Message;
END;
//
DELIMITER ;

-- Test the procedure
CALL Dept_AvgSalary();

-- View result
SELECT * FROM dept_salary;
