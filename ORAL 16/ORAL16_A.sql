-- =========================================================
-- ✅ Q.16 (a)
-- The bank manager has decided to activate all those accounts
-- which were previously marked as inactive for performing no
-- transaction in last 365 days.
-- Write a PL/SQL (MySQL) block using implicit cursor to update
-- the status of such accounts and display a message based on
-- the number of rows affected.
-- =========================================================

CREATE DATABASE DBO16A;
USE DBO16A;

-- Step 1: Create Account table
CREATE TABLE Account (
    AccNo INT PRIMARY KEY,
    Name VARCHAR(50),
    Last_Trans_Date DATE,
    Status VARCHAR(10)
);

-- Step 2: Insert sample data
INSERT INTO Account VALUES
(101, 'Amit', DATE_SUB(CURDATE(), INTERVAL 400 DAY), 'Inactive'),
(102, 'Sneha', DATE_SUB(CURDATE(), INTERVAL 100 DAY), 'Active'),
(103, 'Ravi', DATE_SUB(CURDATE(), INTERVAL 500 DAY), 'Inactive');

-- Step 3: Create procedure using implicit cursor
DELIMITER //
CREATE PROCEDURE Activate_Accounts()
BEGIN
    DECLARE rows_changed INT DEFAULT 0;

    -- Update inactive accounts that had no transactions for over a year
    UPDATE Account
    SET Status = 'Active'
    WHERE Status = 'Inactive'
    AND DATEDIFF(CURDATE(), Last_Trans_Date) > 365;

    -- ROW_COUNT() returns the number of rows affected by last DML statement
    SET rows_changed = ROW_COUNT();

    -- Display message based on result
    IF rows_changed > 0 THEN
        SELECT CONCAT(rows_changed, ' account(s) activated successfully.') AS Message;
    ELSE
        SELECT 'No inactive accounts found for activation.' AS Message;
    END IF;
END;
//
DELIMITER ;

-- Step 4: Test the procedure
CALL Activate_Accounts();
SELECT * FROM Account;
