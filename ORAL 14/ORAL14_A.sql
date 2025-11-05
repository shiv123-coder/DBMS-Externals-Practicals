-- A.Consider table Stud(Roll, Att, Status).
-- Write a PL/SQL block for the following requirement and handle the exceptions.
-- Roll number of student will be entered by user.
-- Attendance of roll number entered by user will be checked in Stud table.
-- If attendance is less than 75% then display the message “Term not granted” and set the status in Stud table as “D”.
-- Otherwise display message “Term granted” and set the status in Stud table as “ND”

-- Create and use the database
CREATE DATABASE DBO14A;
USE DBO14A;

-- Create the Stud table
CREATE TABLE Stud (
    Roll INT PRIMARY KEY,
    Att INT,
    Status VARCHAR(2)
);

-- Insert sample data
INSERT INTO Stud VALUES (101, 80, NULL);
INSERT INTO Stud VALUES (102, 70, NULL);
INSERT INTO Stud VALUES (103, 90, NULL);
INSERT INTO Stud VALUES (104, 65, NULL);

-- ==========================================
-- MySQL Procedure: Check Attendance
-- ==========================================
DELIMITER //
CREATE PROCEDURE sp_check_attendance(IN p_roll_no INT)
BEGIN 
    DECLARE v_att INT;
    DECLARE v_status VARCHAR(2); 
    DECLARE v_message VARCHAR(100); 

    -- Exception handler for "No Data Found"
    DECLARE EXIT HANDLER FOR NOT FOUND 
    BEGIN 
        SELECT 'Student roll number not found.' AS Result; 
    END; 

    -- Fetch attendance for given roll number
    SELECT Att INTO v_att FROM Stud WHERE Roll = p_roll_no;

    -- Check attendance and set status accordingly
    IF v_att < 75 THEN
        SET v_message = 'Term not granted'; 
        SET v_status = 'D'; 
    ELSE 
        SET v_message = 'Term granted'; 
        SET v_status = 'ND'; 
    END IF; 

    -- Update table with status
    UPDATE Stud SET Status = v_status WHERE Roll = p_roll_no;

    -- Display message to user
    SELECT v_message AS Result; 
END //
DELIMITER ;

-- ==========================================
-- To test the procedure
-- ==========================================
CALL sp_check_attendance(102);  -- Output: Term not granted
CALL sp_check_attendance(101);  -- Output: Term granted
CALL sp_check_attendance(999);  -- Output: Student roll number not found.

-- View final data
SELECT * FROM Stud;
