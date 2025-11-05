-- ===============================================================
-- Q.15(a) : User-Defined Exception for Business Rule Violation
-- Business Rule: bal_due (Balance Due) must not be less than 0
-- ===============================================================

-- Create and use database
CREATE DATABASE DBO15A;
USE DBO15A;

-- ---------------------------------------------------------------
-- 1. Create the client_master table
-- ---------------------------------------------------------------
CREATE TABLE client_master (
    client_id INT PRIMARY KEY,
    client_name VARCHAR(50),
    bal_due DECIMAL(10,2)
);

-- Insert sample records
INSERT INTO client_master VALUES 
(1, 'Ravi', 100.00),
(2, 'Anil', -50.00),
(3, 'Kiran', 500.00);

-- ===============================================================
-- METHOD 1️⃣ : Using STORED PROCEDURE (Beginner Friendly)
-- ===============================================================

/*
This method manually checks the business rule and raises a 
user-defined exception using SIGNAL if the balance due is negative.
*/

DELIMITER //
CREATE PROCEDURE check_balance(IN input_client_id INT)
BEGIN
    DECLARE balance_value DECIMAL(10,2);

    -- Declare custom exception
    DECLARE negative_balance CONDITION FOR SQLSTATE '45000';

    -- Fetch current balance
    SELECT bal_due INTO balance_value
    FROM client_master
    WHERE client_id = input_client_id;

    -- Check business rule
    IF balance_value < 0 THEN
        SIGNAL negative_balance
        SET MESSAGE_TEXT = 'Business Rule Violated: Balance Due cannot be negative.';
    ELSE
        SELECT CONCAT('Balance OK. Current Balance = ', balance_value) AS Result;
    END IF;
END //
DELIMITER ;

-- ✅ Test the procedure
-- CALL check_balance(2);   -- Raises error (negative balance)
-- CALL check_balance(1);   -- Shows valid message

-- ===============================================================
-- METHOD 2️⃣ : Using TRIGGER (Automatic Enforcement)
-- ===============================================================

/*
This method automatically checks the business rule every time 
the table is updated. It prevents invalid data from being saved.
*/

DELIMITER //
CREATE TRIGGER trg_check_bal_due
BEFORE UPDATE ON client_master
FOR EACH ROW
BEGIN
    IF NEW.bal_due < 0 THEN
    -- SIGNAL is used in MySQL to raise a user-defined error (exception) manually inside a procedure, trigger, or function.
        
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Business Rule Violated: Balance Due cannot be less than 0.';
    END IF;
END //
DELIMITER ;

-- ✅ Test the trigger
-- UPDATE client_master SET bal_due = 50 WHERE client_id = 1;  -- Valid
-- UPDATE client_master SET bal_due = -20 WHERE client_id = 1; -- Will raise error
