CREATE DATABASE DBO12;
USE DBO12;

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
('M.G.Road',  'Nagpur'),
('CivilLines','Nagpur');

INSERT INTO Customers VALUES
('Anil',   'Delhi'),
('Sunil',  'Nagpur'),
('Ravi',   'Bombay'),
('Meena',  'Nagpur'),
('Kiran',  'Bombay');

INSERT INTO Deposit VALUES
(1001, 'Anil',  'Perryridge', 5000, '1997-01-12'),
(1002, 'Sunil', 'M.G.Road',   1500, '1997-02-10'),
(1003, 'Ravi',  'Downtown',   900,  '1997-03-05'),
(1004, 'Meena', 'CivilLines', 2500, '1997-04-15'),
(1005, 'Kiran', 'Downtown',   3000, '1997-05-01');

INSERT INTO Borrow VALUES
(2001, 'Anil',  'Perryridge', 6000),
(2002, 'Sunil', 'M.G.Road',   2500),
(2003, 'Ravi',  'Downtown',   4000),
(2004, 'Meena', 'CivilLines', 3500);

-- QUERIES

-- 1. Display customer name having living city Bombay and branch city Nagpur.
SELECT d.cname
FROM Deposit d
JOIN Branch b ON d.bname = b.bname
JOIN Customers c ON d.cname = c.cname
WHERE c.city = 'Bombay' AND b.city = 'Nagpur';

-- 2. Display customer name having same living city as their branch city.
SELECT d.cname
FROM Deposit d
JOIN Branch b ON d.bname = b.bname
JOIN Customers c ON d.cname = c.cname
WHERE c.city = b.city;

-- 3. Display customer name who are borrowers as well as depositors 
--    and having living city Nagpur.
SELECT DISTINCT d.cname
FROM Deposit d
JOIN Borrow bo ON d.cname = bo.cname
JOIN Customers c ON d.cname = c.cname
WHERE c.city = 'Nagpur';

-- 4. Display borrower names having deposit amount > 1000 and loan amount > 2000.
SELECT DISTINCT bo.cname
FROM Borrow bo
JOIN Deposit d ON bo.cname = d.cname
WHERE d.amount > 1000 AND bo.amount > 2000;

-- 5. Display customer name living in the city where branch of depositor Sunil is located.
SELECT c.cname
FROM Customers c
WHERE c.city = (
    SELECT b.city
    FROM Deposit d
    JOIN Branch b ON d.bname = b.bname
    WHERE d.cname = 'Sunil'
);

-- 6. Create an index on deposit table.
CREATE INDEX idx_deposit_amount ON Deposit(amount);
