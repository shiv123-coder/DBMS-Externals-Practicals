-- ==========================================================
-- Q.17 (b)
-- Write a PL/SQL block using PARAMETERIZED CURSOR 
-- to merge data from N_RollCall into O_RollCall.
-- If a record already exists in O_RollCall, skip it.
-- ==========================================================

CREATE DATABASE DBO17B;
USE DBO17B;

-- Create old and new RollCall tables
CREATE TABLE O_RollCall (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50)
);

CREATE TABLE N_RollCall (
    RollNo INT,
    Name VARCHAR(50)
);

-- Insert sample data
INSERT INTO O_RollCall VALUES (1, 'Amit'), (2, 'Sneha');
INSERT INTO N_RollCall VALUES (2, 'Sneha'), (3, 'Ravi'), (4, 'Meena');

-- Check data
SELECT * FROM O_RollCall;
SELECT * FROM N_RollCall;

-- Create parameterized cursor procedure
DELIMITER //

CREATE PROCEDURE Merge_RollCall()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE rno INT;
    DECLARE rname VARCHAR(50);

    -- Cursor to read new rollcall table
    DECLARE cur CURSOR FOR SELECT RollNo, Name FROM N_RollCall;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;

    merge_loop: LOOP
        FETCH cur INTO rno, rname;
        IF done = 1 THEN 
            LEAVE merge_loop;
        END IF;

        -- Check if RollNo exists in O_RollCall
        IF (SELECT COUNT(*) FROM O_RollCall WHERE RollNo = rno) = 0 THEN
            INSERT INTO O_RollCall VALUES (rno, rname);
        END IF;
    END LOOP;

    CLOSE cur;
    SELECT 'Merge process completed successfully.' AS Message;
END;
//
DELIMITER ;

-- Test procedure
CALL Merge_RollCall();

-- Check final result
SELECT * FROM O_RollCall;
