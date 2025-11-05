-- Create and use the database
CREATE DATABASE DBO13;
USE DBO13;

-- 1. Create Publisher table
CREATE TABLE Publisher (
    PID INT PRIMARY KEY,
    PName VARCHAR(40),
    Address VARCHAR(100),
    State VARCHAR(40),
    Phone VARCHAR(15),
    EmailID VARCHAR(50)
);

-- 2. Create Book table
CREATE TABLE Book (
    ISBN INT PRIMARY KEY,
    Book_Title VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Copyright_Date DATE,
    Year INT,
    Page_Count INT,
    PID INT,
    FOREIGN KEY (PID) REFERENCES Publisher(PID)
);

-- 3. Create Author table
CREATE TABLE Author (
    AID INT PRIMARY KEY,
    AName VARCHAR(50),
    State VARCHAR(50),
    City VARCHAR(50),
    ZIP VARCHAR(10),
    Phone VARCHAR(15),
    URL VARCHAR(100)
);

-- 4. Create Author_Book table
CREATE TABLE Author_Book (
    AID INT,
    ISBN INT,
    FOREIGN KEY (AID) REFERENCES Author(AID),
    FOREIGN KEY (ISBN) REFERENCES Book(ISBN)
);

-- 5. Create Review table
CREATE TABLE Review (
    RID INT PRIMARY KEY,
    ISBN INT,
    Rating DECIMAL(3,1),
    FOREIGN KEY (ISBN) REFERENCES Book(ISBN)
);

-- Insert sample data
INSERT INTO Publisher VALUES
(1, 'Mehta', 'Andheri, Mumbai', 'Maharashtra', '9876543210', 'mehta@pub.com'),
(2, 'Penguin', 'Delhi', 'Delhi', '9988776655', 'penguin@pub.com');

INSERT INTO Book VALUES
(101, 'Half Girlfriend', 'Romance', 400.00, '2014-07-10', 2014, 320, 1),
(102, 'Revolution 2020', 'Fiction', 350.00, '2011-10-01', 2011, 296, 1),
(103, 'DBMS Concepts', 'Education', 600.00, '2015-08-10', 2015, 850, 2),
(104, 'C Programming', 'Education', 200.00, '2012-02-25', 2012, 90, 2);

INSERT INTO Author VALUES
(1, 'Chetan Bhagat', 'Maharashtra', 'Mumbai', '400001', '9000000001', 'www.chetanbhagat.com'),
(2, 'Korth', 'Maharashtra', 'Pune', '411001', '9000000002', 'www.korthdb.com'),
(3, 'Ravi Sharma', 'Maharashtra', 'Pune', '411002', '9000000003', 'www.ravisharma.com');

INSERT INTO Author_Book VALUES
(1, 101),
(1, 102),
(2, 103),
(3, 104);

INSERT INTO Review VALUES
(1, 101, 4.5),
(2, 102, 4.3),
(3, 103, 4.8),
(4, 104, 3.9);

-- QUERIES

-- 1. Retrieve city, phone, url of author whose name is ‘CHETAN BHAGAT’.
SELECT City, Phone, URL
FROM Author
WHERE AName = 'Chetan Bhagat';

-- 2. Retrieve book title, review id and rating of all books.
SELECT b.Book_Title, r.RID, r.Rating
FROM Book b
JOIN Review r ON b.ISBN = r.ISBN;

-- 3. Retrieve book title, price, author name and url for publishers ‘MEHTA’.
SELECT b.Book_Title, b.Price, a.AName, a.URL
FROM Book b
JOIN Publisher p ON b.PID = p.PID
JOIN Author_Book ab ON b.ISBN = ab.ISBN
JOIN Author a ON ab.AID = a.AID
WHERE p.PName = 'Mehta';

-- 4. In a PUBLISHER relation change the phone number of ‘MEHTA’ to 123456.
UPDATE Publisher
SET Phone = '123456'
WHERE PName = 'Mehta';

-- 5. Calculate and display the average, maximum, minimum price of each publisher.
SELECT p.PName,
       AVG(b.Price) AS Avg_Price,
       MAX(b.Price) AS Max_Price,
       MIN(b.Price) AS Min_Price
FROM Book b
JOIN Publisher p ON b.PID = p.PID
GROUP BY p.PName;

-- 6. Delete details of all books having a page count less than 100.
DELETE FROM Book
WHERE Page_Count < 100;

-- 7. Retrieve details of all authors residing in city Pune and whose name begins with character ‘R’.
SELECT *
FROM Author
WHERE City = 'Pune' AND AName LIKE 'R%';

-- 8. Retrieve details of authors residing in same city as ‘Korth’.
SELECT *
FROM Author
WHERE City = (SELECT City FROM Author WHERE AName = 'Korth');

-- 9. Create a procedure to update the value of page count of a book of given ISBN.
DELIMITER //
CREATE PROCEDURE Update_PageCount(IN book_isbn INT, IN new_pagecount INT)
BEGIN
    UPDATE Book
    SET Page_Count = new_pagecount
    WHERE ISBN = book_isbn;
END //
DELIMITER ;

-- Example call:
-- CALL Update_PageCount(103, 900);

-- 10. Create a function that returns the price of book with a given ISBN.
DELIMITER //
CREATE FUNCTION GetBookPrice(book_isbn INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE book_price DECIMAL(10,2);
    SELECT Price INTO book_price FROM Book WHERE ISBN = book_isbn;
    RETURN book_price;
END //
DELIMITER ;

-- Example call:
-- SELECT GetBookPrice(101) AS Book_Price;
