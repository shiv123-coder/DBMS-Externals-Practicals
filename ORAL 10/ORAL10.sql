-- Create and use the database
CREATE DATABASE DBO10;
USE DBO10;

-- 1. Create Branch table
CREATE TABLE Branch (
    bname VARCHAR(30) PRIMARY KEY,
    city  VARCHAR(30)
);

-- 2. Create Customers table
CREATE TABLE Customers (
    cname VARCHAR(30) PRIMARY KEY,
    city  VARCHAR(30)
);

-- 3. Create Deposit table
CREATE TABLE Deposit (
    actno  INT PRIMARY KEY,
    cname  VARCHAR(30),
    bname  VARCHAR(30),
    amount DECIMAL(10,2),
    adate  DATE,
    FOREIGN KEY (cname) REFERENCES Customers(cname),
    FOREIGN KEY (bname) REFERENCES Branch(bname)
);

-- 4. Create Borrow table
CREATE TABLE Borrow (
    loanno INT PRIMARY KEY,
    cname  VARCHAR(30),
    bname  VARCHAR(30),
    amount DECIMAL(10,2),
    FOREIGN KEY (cname) REFERENCES Customers(cname),
    FOREIGN KEY (bname) REFERENCES Branch(bname)
);

-- Insert sample data
INSERT INTO Branch VALUES
('Perryridge', 'Delhi'),
('Downtown',  'Bombay'),
('M.G.Road',  'Bangalore'),
('Central',   'Bombay');

INSERT INTO Customers VALUES
('Anil',   'Pune'),
('Sunita', 'Bangalore'),
('Ravi',   'Bombay'),
('Meena',  'Delhi'),
('Kiran',  'Bombay');

INSERT INTO Deposit VALUES
(101, 'Anil',   'Perryridge', 7000, '1997-01-12'),
(102, 'Sunita', 'M.G.Road',   3500, '1997-02-15'),
(103, 'Ravi',   'Downtown',   8000, '1996-12-20'),
(104, 'Meena',  'Central',    4000, '1997-03-01'),
(105, 'Kiran',  'Downtown',   6000, '1997-02-28');

INSERT INTO Borrow VALUES
(201, 'Anil',   'Perryridge', 5000),
(202, 'Ravi',   'Downtown',   9000),
(203, 'Kiran',  'Central',    7000);

-- QUERIES
-- a. Display names of all branches located in city Bombay.
SELECT bname
FROM Branch
WHERE city = 'Bombay';

-- b. Display account no. and amount of depositors.
SELECT actno, amount
FROM Deposit;

-- c. Update the city of customer Anil from Pune to Mumbai.
UPDATE Customers
SET city = 'Mumbai'
WHERE cname = 'Anil';

-- d. Find the number of depositors in the bank.
SELECT COUNT(*) AS Total_Depositors
FROM Deposit;

-- e. Calculate Min, Max amount of customers.
SELECT MIN(amount) AS Min_Amount,
       MAX(amount) AS Max_Amount
FROM Deposit;

-- f. Create an index on deposit table.
CREATE INDEX idx_deposit_amount
ON Deposit(amount);

-- g. Create a view on Borrow table.
CREATE VIEW Borrow_View AS
SELECT loanno, cname, bname, amount
FROM Borrow;

-- Display data from the view
SELECT * FROM Borrow_View;
