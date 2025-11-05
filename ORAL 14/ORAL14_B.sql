-- b) Write a PL/SQL block for following requirement using user defined exception handling. The 
-- account_master table records the current balance for an account, which is updated whenever, any 
-- deposits or withdrawals takes place. If the withdrawal attempted is more than the current balance 
-- held in the account. The user defined exception is raised, displaying an appropriate message. 
-- Write a PL/SQL block for above requirement using user defined exception handling.

-- Create and use database
CREATE DATABASE DBO14B;
USE DBO14B;

-- Create table
CREATE TABLE account_master (
    acc_no INT PRIMARY KEY,
    balance DECIMAL(10,2)
);

-- Insert sample record
INSERT INTO account_master VALUES (1, 5000.00);

-- =======================================================
-- Procedure: withdraw_money
-- Purpose : Withdraw money and raise custom error if amount > balance
-- =======================================================
DELIMITER //
CREATE PROCEDURE withdraw_money(
    IN input_acc_no INT,
    IN withdraw_amt DECIMAL(10,2)
)
BEGIN
    DECLARE current_bal DECIMAL(10,2);

    -- Declare user-defined error condition
    DECLARE not_enough_money CONDITION FOR SQLSTATE '45000';

    -- Get the current balance for the given account
    SELECT balance INTO current_bal
    FROM account_master
    WHERE acc_no = input_acc_no;

    -- Check if withdrawal is possible
    IF current_bal < withdraw_amt THEN
        /*
           SIGNAL is used to raise our own (custom) error.
           SQLSTATE '45000' means a user-defined exception.
           MESSAGE_TEXT is the message shown to the user.
        */
        SIGNAL not_enough_money
        SET MESSAGE_TEXT = 'Error: Withdrawal amount is greater than current balance.';
    ELSE
        -- Deduct the amount and update balance
        UPDATE account_master
        SET balance = current_bal - withdraw_amt
        WHERE acc_no = input_acc_no;

        -- Show confirmation
        SELECT 'Withdrawal successful!' AS Message,
               balance AS New_Balance
        FROM account_master
        WHERE acc_no = input_acc_no;
    END IF;
END //
DELIMITER ;

-- =======================================================
-- Test the procedure
-- =======================================================

-- Case 1: Will raise user-defined exception
CALL withdraw_money(1, 6000.00);

-- Case 2: Will succeed
CALL withdraw_money(1, 1000.00);

-- Check final table
SELECT * FROM account_master;
