
-- =========================================================
-- ✅ Q.16 (c)
-- College has decided to mark all students as detained (D)
-- who are having attendance less than 75%.
-- Whenever such update takes place, a record for the same is
-- maintained in the D_Stud table.
-- Use explicit cursor in MySQL (DECLARE CURSOR + FETCH + LOOP)
-- =========================================================

CREATE DATABASE DBO16C;
USE DBO16C;

-- Step 1: Create student and detained student tables
CREATE TABLE Stud21 (
    Roll INT,
    Att INT,
    Status VARCHAR(1)
);

CREATE TABLE D_Stud (
    Roll INT,
    Att INT,
    Detain_Date DATE
);

-- Step 2: Insert sample data
INSERT INTO Stud21 VALUES
(1, 80, 'P'),  -- P = Present / Not detained
(2, 65, 'P'),
(3, 74, 'P'),
(4, 90, 'P');

-- Step 3: Procedure using explicit cursor
DELIMITER //
CREATE PROCEDURE Detain_Students()
BEGIN
    -- Declare variables for cursor
    DECLARE done INT DEFAULT 0;
    DECLARE v_roll INT;
    DECLARE v_att INT;

    -- Declare cursor to select students with attendance < 75
    DECLARE cur CURSOR FOR
        SELECT Roll, Att FROM Stud21 WHERE Att < 75;

    -- Handler: what to do when no more rows to fetch
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    -- Open cursor
    OPEN cur;

    read_loop: LOOP
        -- Fetch data from cursor into variables
        FETCH cur INTO v_roll, v_att;
        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Update student status to 'D' for detained
        UPDATE Stud21 SET Status = 'D' WHERE Roll = v_roll;

        -- Insert record into D_Stud table for tracking
        INSERT INTO D_Stud VALUES (v_roll, v_att, CURDATE());
    END LOOP;

    -- Close cursor
    CLOSE cur;

    -- Display completion message
    SELECT 'Students with less than 75% attendance have been detained.' AS Message;
END;
//
DELIMITER ;

-- Step 4: Test the procedure
CALL Detain_Students();

SELECT * FROM Stud21;
SELECT * FROM D_Stud;
