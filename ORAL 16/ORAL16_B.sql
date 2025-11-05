
-- =========================================================
-- ✅ Q.16 (b)
-- Organization has decided to increase salary of employees by 10%
-- who are having salary less than the average salary of the organization.
-- Whenever such salary updates take place, record the change in
-- increment_salary table.
-- Use implicit cursor attributes.
-- =========================================================

CREATE DATABASE DBO16B;
USE DBO16B;

-- Step 1: Create Employee and Increment_Salary tables
CREATE TABLE Employee (
    EmpNo INT PRIMARY KEY,
    Name VARCHAR(50),
    Salary DECIMAL(10,2)
);

CREATE TABLE Increment_Salary (
    EmpNo INT,
    Old_Salary DECIMAL(10,2),
    New_Salary DECIMAL(10,2),
    FOREIGN KEY (EmpNo) REFERENCES Employee(EmpNo)
);

-- Step 2: Insert sample data
INSERT INTO Employee VALUES
(1, 'Amit', 30000),
(2, 'Sneha', 45000),
(3, 'Ravi', 25000),
(4, 'Neha', 60000);

-- Step 3: Create procedure to update salaries and record increments
DELIMITER //
CREATE PROCEDURE Update_Salary()
BEGIN
    DECLARE avg_sal DECIMAL(10,2);
    DECLARE rows_changed INT DEFAULT 0;

    -- Calculate average salary of the organization
    SELECT AVG(Salary) INTO avg_sal FROM Employee;

    -- Increase salary by 10% for employees below average salary
    UPDATE Employee
    SET Salary = Salary * 1.10
    WHERE Salary < avg_sal;

    SET rows_changed = ROW_COUNT();

    -- Record updated salaries in increment_salary table
    INSERT INTO Increment_Salary (EmpNo, Old_Salary, New_Salary)
    SELECT EmpNo, Salary/1.10, Salary FROM Employee
    WHERE Salary/1.10 < avg_sal;

    -- Display output message
    IF rows_changed > 0 THEN
        SELECT CONCAT(rows_changed, ' employee(s) received 10% increment.') AS Message;
    ELSE
        SELECT 'No employee qualified for increment.' AS Message;
    END IF;
END;
//
DELIMITER ;

-- Step 4: Test the procedure
CALL Update_Salary();

SELECT * FROM Employee;
SELECT * FROM Increment_Salary;
