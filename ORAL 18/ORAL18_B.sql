-- Step 1: Create database
CREATE DATABASE IF NOT EXISTS DBO18B;
USE DBO18B;

-- Step 2: Create Emp table
CREATE TABLE IF NOT EXISTS Emp (
    e_no INT PRIMARY KEY,
    e_name VARCHAR(100),
    salary DECIMAL(10,2)
);

-- Step 3: Create Tracking table
CREATE TABLE IF NOT EXISTS Tracking (
    e_no INT,
    salary DECIMAL(10,2),
    action_type VARCHAR(10),  -- 'INSERT' or 'UPDATE'
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Step 4: BEFORE INSERT trigger
DELIMITER //
CREATE TRIGGER trg_salary_check_insert
BEFORE INSERT ON Emp
FOR EACH ROW
BEGIN
    IF NEW.salary < 50000 THEN
        -- Log attempted insert
        INSERT INTO Tracking(e_no, salary, action_type) 
        VALUES (NEW.e_no, NEW.salary, 'INSERT');
        -- Reject insert with error
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Salary cannot be less than 50,000. Attempt logged.';
    END IF;
END //
DELIMITER ;

-- Step 5: BEFORE UPDATE trigger
DELIMITER //
CREATE TRIGGER trg_salary_check_update
BEFORE UPDATE ON Emp
FOR EACH ROW
BEGIN
    IF NEW.salary < 50000 THEN
        -- Log attempted update
        INSERT INTO Tracking(e_no, salary, action_type) 
        VALUES (NEW.e_no, NEW.salary, 'UPDATE');
        -- Reject update with error
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Salary cannot be less than 50,000. Attempt logged.';
    END IF;
END //
DELIMITER ;

-- Step 6: Test the triggers
-- INSERT INTO Emp VALUES (1, 'John', 40000);  -- Fails & logs to Tracking
-- UPDATE Emp SET salary = 30000 WHERE e_no = 1; -- Fails & logs to Tracking
-- SELECT * FROM Tracking;
