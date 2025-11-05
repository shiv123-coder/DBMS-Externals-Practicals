-- ============================================================
-- Q.18(a)
-- Write UPDATE and DELETE triggers on clientmstr table.
-- The system should keep track of the records that are being 
-- updated or deleted. The old values of those records should be 
-- inserted into audit_trade table.
-- ============================================================

-- Step 1: Use database
CREATE DATABASE DBO18A;
USE DBO18A;

-- Step 2: Create main table
CREATE TABLE clientmstr (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    balance DECIMAL(10,2)
);

-- Step 3: Create audit table to store deleted/old data
CREATE TABLE audit_trade (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action_type VARCHAR(10),
    old_name VARCHAR(100),
    old_balance DECIMAL(10,2),
    change_time DATETIME
);

-- Step 4: Insert sample record
INSERT INTO clientmstr VALUES (1, 'Client A', 1000.00);

-- Step 5: Create BEFORE UPDATE trigger
DELIMITER //
CREATE TRIGGER trg_audit_update
BEFORE UPDATE ON clientmstr
FOR EACH ROW
BEGIN
    -- Save old values before update
    INSERT INTO audit_trade (action_type, old_name, old_balance, change_time)
    VALUES ('UPDATE', OLD.name, OLD.balance, NOW());
END //
DELIMITER ;

-- Step 6: Create BEFORE DELETE trigger
DELIMITER //
CREATE TRIGGER trg_audit_delete
BEFORE DELETE ON clientmstr
FOR EACH ROW
BEGIN
    -- Save old values before delete
    INSERT INTO audit_trade (action_type, old_name, old_balance, change_time)
    VALUES ('DELETE', OLD.name, OLD.balance, NOW());
END //
DELIMITER ;

-- Step 7: Test the triggers
-- UPDATE clientmstr SET balance = 1200 WHERE id = 1;
-- DELETE FROM clientmstr WHERE id = 1;
-- SELECT * FROM audit_trade;

-- Explanation (for beginners):
-- OLD refers to data before UPDATE or DELETE.
-- These triggers run automatically whenever a row changes.
-- The audit_trade table keeps history for tracking changes.
