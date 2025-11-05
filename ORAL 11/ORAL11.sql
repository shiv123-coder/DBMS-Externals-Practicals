CREATE DATABASE DBO11;
USE DBO11;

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
('Downtown',  'Mumbai'),
('Karolbagh', 'Pune'),
('M.G.Road',  'Bangalore');

INSERT INTO Customers VALUES
('Anil',  'Delhi'),
('Sunil', 'Pune'),
('Ravi',  'Mumbai'),
('Meena', 'Bangalore'),
('Kiran', 'Pune');

INSERT INTO Deposit VALUES
(1001, 'Anil',  'Perryridge', 5000, '1997-01-12'),
(1002, 'Sunil', 'Karolbagh',  7000, '1997-03-10'),
(1003, 'Ravi',  'Downtown',   8000, '1997-02-05'),
(1004, 'Meena', 'M.G.Road',   4000, '1997-04-15'),
(1005, 'Kiran', 'Karolbagh',  6500, '1997-05-01');

INSERT INTO Borrow VALUES
(2001, 'Anil',  'Perryridge', 6000),
(2002, 'Sunil', 'Karolbagh',  7000),
(2003, 'Kiran', 'Downtown',   9000);

-- QUERIES

-- a. Display account date of customer Anil.
SELECT adate
FROM Deposit
WHERE cname = 'Anil';

-- b. Modify the size of attribute of amount in deposit.
ALTER TABLE Deposit
MODIFY amount DECIMAL(12,2);

-- c. Display names of customers living in city Pune.
SELECT cname
FROM Customers
WHERE city = 'Pune';

-- d. Display name of the city where branch KAROLBAGH is located.
SELECT city
FROM Branch
WHERE bname = 'Karolbagh';

-- e. Find the number of tuples in the customer relation.
SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- f. Delete all the records of customer Sunil.
DELETE FROM Customers
WHERE cname = 'Sunil';

-- g. Create a view on deposit table.
CREATE VIEW Deposit_View AS
SELECT actno, cname, bname, amount, adate
FROM Deposit;

-- Display data from the view
SELECT * FROM Deposit_View;
