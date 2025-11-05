-- ============================================================
-- DATABASE : DBO6 (Hotel Management System)
-- ============================================================

CREATE DATABASE IF NOT EXISTS DBO6;
USE DBO6;

-- ============================================================
-- 1. TABLE CREATION
-- ============================================================

CREATE TABLE Hotel (
    HotelNo INT PRIMARY KEY,
    Name VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Room (
    RoomNo INT,
    HotelNo INT,
    Type VARCHAR(20),
    Price DECIMAL(8,2),
    PRIMARY KEY (RoomNo, HotelNo),
    FOREIGN KEY (HotelNo) REFERENCES Hotel(HotelNo)
);

CREATE TABLE Guest (
    GuestNo INT PRIMARY KEY,
    GuestName VARCHAR(50),
    GuestAddress VARCHAR(100)
);

CREATE TABLE Booking (
    HotelNo INT,
    GuestNo INT,
    RoomNo INT,
    DateFrom DATE,
    DateTo DATE,
    PRIMARY KEY (HotelNo, GuestNo, RoomNo, DateFrom),
    FOREIGN KEY (HotelNo) REFERENCES Hotel(HotelNo),
    FOREIGN KEY (GuestNo) REFERENCES Guest(GuestNo),
    FOREIGN KEY (RoomNo, HotelNo) REFERENCES Room(RoomNo, HotelNo)
);

-- ============================================================
-- 2. SAMPLE DATA (ASSUMED FOR EXAM)
-- ============================================================

INSERT INTO Hotel VALUES
(1, 'Grosvenor Hotel', 'London'),
(2, 'Sunrise Hotel', 'Manchester'),
(3, 'Elite Inn', 'London');

INSERT INTO Room VALUES
(101, 1, 'Single', 35.00),
(102, 1, 'Double', 50.00),
(103, 1, 'Family', 70.00),
(201, 2, 'Double', 45.00),
(202, 2, 'Family', 60.00),
(301, 3, 'Double', 55.00),
(302, 3, 'Single', 40.00);

INSERT INTO Guest VALUES
(1, 'John Smith', '23 King St, London'),
(2, 'Emma Brown', '45 Hill Rd, Manchester'),
(3, 'David Wilson', '89 Oxford St, London'),
(4, 'Sophia Jones', '14 Queen Ave, London');

INSERT INTO Booking VALUES
(1, 1, 101, '2025-11-01', '2025-11-04'),
(1, 3, 102, '2025-11-02', '2025-11-06'),
(2, 2, 201, '2025-10-29', '2025-11-03'),
(3, 4, 301, '2025-11-01', NULL); -- example of booking with no end date

-- ============================================================
-- 3. SQL QUERIES (EXAM QUESTIONS)
-- ============================================================

-- 1️⃣ List full details of all hotels.
SELECT * FROM Hotel;

-- 2️⃣ List full details of all hotels in London.
SELECT * FROM Hotel WHERE City = 'London';

-- 3️⃣ List all guests currently staying at the Grosvenor Hotel.
SELECT g.* 
FROM Guest g
JOIN Booking b ON g.GuestNo = b.GuestNo
JOIN Hotel h ON b.HotelNo = h.HotelNo
WHERE h.Name = 'Grosvenor Hotel'
  AND CURDATE() BETWEEN b.DateFrom AND IFNULL(b.DateTo, CURDATE());

-- 4️⃣ List the names and addresses of all guests in London, ordered by name.
-- (Assuming “guests in London” means guests staying at hotels in London)
SELECT DISTINCT g.GuestName, g.GuestAddress
FROM Guest g
JOIN Booking b ON g.GuestNo = b.GuestNo
JOIN Hotel h ON b.HotelNo = h.HotelNo
WHERE h.City = 'London'
ORDER BY g.GuestName;

-- 5️⃣ List the bookings for which no DateTo has been specified.
SELECT * FROM Booking WHERE DateTo IS NULL;

-- 6️⃣ How many hotels are there?
SELECT COUNT(*) AS TotalHotels FROM Hotel;

-- 7️⃣ List rooms currently unoccupied at the Grosvenor Hotel.
SELECT r.*
FROM Room r
JOIN Hotel h ON r.HotelNo = h.HotelNo
WHERE h.Name = 'Grosvenor Hotel'
AND r.RoomNo NOT IN (
    SELECT b.RoomNo
    FROM Booking b
    WHERE b.HotelNo = h.HotelNo
      AND CURDATE() BETWEEN b.DateFrom AND IFNULL(b.DateTo, CURDATE())
);

-- 8️⃣ What is the lost income from unoccupied rooms at each hotel today?
SELECT 
    h.Name AS HotelName,
    SUM(r.Price) AS LostIncome
FROM Room r
JOIN Hotel h ON r.HotelNo = h.HotelNo
WHERE NOT EXISTS (
    SELECT 1
    FROM Booking b
    WHERE b.HotelNo = r.HotelNo
      AND b.RoomNo = r.RoomNo
      AND CURDATE() BETWEEN b.DateFrom AND IFNULL(b.DateTo, CURDATE())
)
GROUP BY h.Name;

-- 9️⃣ Create index on one of the fields and show its performance.
CREATE INDEX idx_room_type ON Room(Type);
EXPLAIN SELECT * FROM Room WHERE Type = 'Double';

-- 🔟 Create one view on above database and query it.
CREATE VIEW HotelGuestList AS
SELECT h.Name AS HotelName, g.GuestName, b.DateFrom, b.DateTo
FROM Hotel h
JOIN Booking b ON h.HotelNo = b.HotelNo
JOIN Guest g ON b.GuestNo = g.GuestNo;

SELECT * FROM HotelGuestList WHERE HotelName = 'Grosvenor Hotel';
