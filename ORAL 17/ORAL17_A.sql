-- ==========================================================
-- Q.17 (a)
-- The bank manager has decided to activate all those accounts 
-- which were previously marked as 'INACTIVE' for performing 
-- no transactions in last 365 days.
-- Write a PL/SQL (MySQL) block using IMPLICIT CURSOR to:
--   → Update the account status to 'ACTIVE'
--   → Display message based on number of rows affected
-- Use: ROW_COUNT(), FOUND, NOT FOUND equivalent logic
-- ==========================================================

-- Create and use the database
CREATE DATABASE DBO17A;
USE DBO17A;

-- Create table
CREATE TABLE BankAccounts (
    AccNo INT PRIMARY KEY,
    Cname VARCHAR(50),
    Last_Transaction DATE,
    Status VARCHAR(10)
);

-- Insert sample data
INSERT INTO BankAccounts VALUES
(101, 'Anil', '2024-10-15', 'ACTIVE'),
(102, 'Sunita', '2023-01-10', 'INACTIVE'),
(103, 'Ravi', '2022-10-01', 'INACTIVE'),
(104, 'Kiran', '2024-08-10', 'ACTIVE');

-- Check data before
SELECT * FROM BankAccounts;

-- Create procedure to activate old inactive accounts
DELIMITER //

CREATE PROCEDURE Activate_Accounts()
BEGIN
    -- Update inactive accounts whose last transaction > 365 days
    UPDATE BankAccounts
    SET Status = 'ACTIVE'
    WHERE Status = 'INACTIVE'
      AND DATEDIFF(CURDATE(), Last_Transaction) > 365;

    -- Display message based on affected rows
    IF ROW_COUNT() > 0 THEN
        SELECT CONCAT(ROW_COUNT(), ' accounts activated successfully.') AS Message;
    ELSE
        SELECT 'No accounts required activation.' AS Message;
    END IF;
END;
//
DELIMITER ;

-- Test
CALL Activate_Accounts();

-- View updated table
SELECT * FROM BankAccounts;
