-- ==========================================================
-- Q.15 (b)
-- Write an SQL code block
-- Tables:
--   Borrow(Roll_no, Name, DateofIssue, NameofBook, Status)
--   Fine(Roll_no, Date, Amt)
-- Accept roll_no & name of book from user.
-- Check the number of days (from DateOfIssue):
--   → If days between 15–30  → fine = Rs.5 per day
--   → If days >30            → fine = Rs.50 per day
--   → If days <15            → no fine
-- After submitting the book, Status changes from 'I' to 'R'.
-- If fine applies, record details into Fine table.
-- Handle exceptions using a named exception handler.
-- ==========================================================

-- 1️⃣ Create and use the database
CREATE DATABASE DBO15B;
USE DBO15B;

-- 2️⃣ Create Borrow table
CREATE TABLE Borrow (
    Roll_no INT PRIMARY KEY,
    Name VARCHAR(100),
    DateOfIssue DATE,
    NameOfBook VARCHAR(100),
    Status CHAR(1) CHECK (Status IN ('I','R'))
);

-- 3️⃣ Create Fine table
CREATE TABLE Fine (
    Roll_no INT,
    Date DATE,
    Amt DECIMAL(10,2),
    FOREIGN KEY (Roll_no) REFERENCES Borrow(Roll_no)
);

-- 4️⃣ Insert sample records
INSERT INTO Borrow (Roll_no, Name, DateOfIssue, NameOfBook, Status) VALUES
(1, 'Amit', '2025-08-20', 'DBMS', 'I'),
(2, 'Sneha', '2025-08-10', 'OS', 'I'),
(3, 'Ravi', '2025-07-01', 'JAVA', 'I');

-- 5️⃣ Check the initial data
SELECT * FROM Borrow;
SELECT * FROM Fine;

-- 6️⃣ Create procedure to calculate fine and update book status
DELIMITER //

CREATE PROCEDURE ReturnBook(
    IN p_Roll_no INT,
    IN p_BookName VARCHAR(100)
)
BEGIN
    DECLARE v_days INT;
    DECLARE v_msg VARCHAR(100);

    -- Named exception handler: when no matching record found
    DECLARE CONTINUE HANDLER FOR NOT FOUND
    BEGIN
        SELECT 'Record not found for given Roll number or Book name.' AS Message;
    END;

    -- Calculate total days since book issue
    SELECT DATEDIFF(CURDATE(), DateOfIssue)
    INTO v_days
    FROM Borrow
    WHERE Roll_no = p_Roll_no AND NameOfBook = p_BookName AND Status = 'I';

    -- Fine calculation logic
    IF v_days BETWEEN 15 AND 30 THEN
        INSERT INTO Fine VALUES (p_Roll_no, CURDATE(), v_days * 5);
        SET v_msg = CONCAT('Fine applied: Rs ', v_days * 5);
    ELSEIF v_days > 30 THEN
        INSERT INTO Fine VALUES (p_Roll_no, CURDATE(), v_days * 50);
        SET v_msg = CONCAT('Fine applied: Rs ', v_days * 50);
    ELSE
        SET v_msg = 'No fine applied.';
    END IF;

    -- Update book status to Returned
    UPDATE Borrow
    SET Status = 'R'
    WHERE Roll_no = p_Roll_no AND NameOfBook = p_BookName;

    -- Display final message
    SELECT CONCAT('Book "', p_BookName, '" returned successfully. Days kept: ', v_days, '. ', v_msg) AS Result;
END;
//
DELIMITER ;

-- 7️⃣ Test the procedure
CALL ReturnBook(1, 'DBMS');  -- Between 15–30 days → fine ₹5/day
CALL ReturnBook(2, 'OS');    -- >30 days → fine ₹50/day
CALL ReturnBook(3, 'JAVA');  -- >30 days → fine ₹50/day
CALL ReturnBook(10, 'C');    -- Invalid roll number → handled by exception

-- 8️⃣ Check updated data
SELECT * FROM Borrow;
SELECT * FROM Fine;

-- ==========================================================
-- 🧾 Explanation:
-- DATEDIFF() calculates how long the book was kept.
-- Fine = ₹5/day (15–30 days), ₹50/day (>30 days), else no fine.
-- After return, Status changes from 'I' (Issued) to 'R' (Returned).
-- CONTINUE HANDLER handles missing Roll_no or Book safely.
-- ==========================================================
