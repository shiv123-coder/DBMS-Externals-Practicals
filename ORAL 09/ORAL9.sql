-- Create and use the database
CREATE DATABASE DBO9;
USE DBO9;

-- 1. Create Branch table
CREATE TABLE Branch (
    bname VARCHAR(30) PRIMARY KEY,
    city VARCHAR(30)
);

-- 2. Create Customers table
CREATE TABLE Customers (
    cname VARCHAR(30) PRIMARY KEY,
    city VARCHAR(30)
);

-- 3. Create Deposit table
CREATE TABLE Deposit (
    actno INT PRIMARY KEY,
    cname VARCHAR(30),
    bname VARCHAR(30),
    amount DECIMAL(10,2),
    adate DATE,
    FOREIGN KEY (cname) REFERENCES Customers(cname),
    FOREIGN KEY (bname) REFERENCES Branch(bname)
);

-- 4. Create Borrow table
CREATE TABLE Borrow (
    loanno INT PRIMARY KEY,
    cname VARCHAR(30),
    bname VARCHAR(30),
    amount DECIMAL(10,2),
    FOREIGN KEY (cname) REFERENCES Customers(cname),
    FOREIGN KEY (bname) REFERENCES Branch(bname)
);

-- Insert sample data into Branch
INSERT INTO Branch VALUES 
('Perryridge', 'Delhi'),
('Downtown', 'Mumbai'),
('M.G.Road', 'Bangalore');

-- Insert sample data into Customers
INSERT INTO Customers VALUES
('Anil', 'Delhi'),
('Sunita', 'Pune'),
('Ravi', 'Mumbai'),
('Meena', 'Bangalore'),
('Kiran', 'Delhi');

-- Insert sample data into Deposit
INSERT INTO Deposit VALUES
(1001, 'Anil', 'Perryridge', 5000, '1996-12-15'),
(1002, 'Sunita', 'Downtown', 3500, '1996-12-05'),
(1003, 'Ravi', 'Perryridge', 12000, '1997-02-10'),
(1004, 'Meena', 'M.G.Road', 4500, '1997-03-25'),
(1005, 'Kiran', 'Downtown', 8000, '1996-11-20');

-- Insert sample data into Borrow
INSERT INTO Borrow VALUES
(2001, 'Anil', 'Perryridge', 6000),
(2002, 'Ravi', 'Downtown', 9000),
(2003, 'Meena', 'M.G.Road', 7000);

-- QUERIES
-- 1. Display names of depositors having amount greater than 4000.
SELECT cname, amount
FROM Deposit
WHERE amount > 4000;

-- 2. Display account date of customer Anil.
SELECT adate
FROM Deposit
WHERE cname = 'Anil';

-- 3. Display account no. and deposit amount of customers having account opened 
-- between dates 1-12-96 and 1-5-97.
SELECT actno, amount, adate
FROM Deposit
WHERE adate BETWEEN '1996-12-01' AND '1997-05-01';

-- 4. Find the average account balance at the Perryridge branch.
SELECT bname, AVG(amount) AS Avg_Balance
FROM Deposit
WHERE bname = 'Perryridge';

-- 5. Find the names of all branches where the average account balance is more than $1,200.
SELECT bname
FROM Deposit
GROUP BY bname
HAVING AVG(amount) > 1200;

-- Alternative way
SELECT bname, AVG(amount) AS avg_balance
FROM Deposit
GROUP BY bname
HAVING avg_balance > 1200;

-- 6. Delete depositors having deposit less than 5000.
DELETE FROM Deposit
WHERE amount < 5000;

-- 7. Create a view on deposit table.
CREATE VIEW Deposit_View AS
SELECT actno, cname, bname, amount, adate
FROM Deposit;

-- Display data from the view
SELECT * FROM Deposit_View;
