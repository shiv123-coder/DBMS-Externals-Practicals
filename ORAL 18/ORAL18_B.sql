-- ============================================================
-- Q.18(b)
-- Write BEFORE triggers for INSERT and UPDATE on Emp table.
-- Trigger action:
-- 1) Reject salary less than Rs. 50,000.
-- 2) Log the attempted insert/update into Tracking table.
-- ============================================================

-- Step 1: Use database
CREATE DATABASE DBO18B;
USE DBO18B;

-- Step 2: Create main table
CREATE TABLE Emp (
    e_no INT,
    e_name VARCHAR(100),
    salary DECIMAL(10,2)
);

-- Step 3: Create tracking table for invalid salary attempts
CREATE TABLE Tracking (
    e_no INT,
    salary DECIMAL(10,2)
);

-- Step 4: Create BEFORE INSERT trigger
DELIMITER //
CREATE TRIGGER trg_salary_check_insert
BEFORE INSERT ON Emp
FOR EACH ROW
BEGIN
    -- Check salary before inserting
    IF NEW.salary < 50000 THEN
        -- Log attempt
        INSERT INTO Tracking(e_no, salary) VALUES (NEW.e_no, NEW.salary);
        -- Stop the operation with a custom error message
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Salary cannot be less than 50,000. Attempt logged.';
    END IF;
END //
DELIMITER ;

-- Step 5: Create BEFORE UPDATE trigger
DELIMITER //
CREATE TRIGGER trg_salary_check_update
BEFORE UPDATE ON Emp
FOR EACH ROW
BEGIN
    -- Check salary before updating
    IF NEW.salary < 50000 THEN
        -- Log attempt
        INSERT INTO Tracking(e_no, salary) VALUES (NEW.e_no, NEW.salary);
        -- Stop the update operation
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Salary cannot be less than 50,000. Attempt logged.';
    END IF;
END //
DELIMITER ;

-- Step 6: Test the triggers
-- INSERT INTO Emp VALUES (1, 'John', 40000);  -- Will fail and log to Tracking
-- UPDATE Emp SET salary = 30000 WHERE e_no = 1; -- Will fail if record exists
-- SELECT * FROM Tracking;

-- Short Explanation:
-- NEW is used to access data being inserted or updated.
-- SIGNAL creates a user-defined error message and stops execution.
-- Tracking table keeps record of all invalid salary attempts.
