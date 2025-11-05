-- 1️⃣ Create and use database
CREATE DATABASE DBO4;
USE DBO4;

-- 2️⃣ Create tables
CREATE TABLE Hotel (
  HotelNo VARCHAR(10) PRIMARY KEY,
  Name VARCHAR(100),
  City VARCHAR(50)
);

CREATE TABLE Guest (
  GuestNo VARCHAR(10) PRIMARY KEY,
  GuestName VARCHAR(100),
  GuestAddress VARCHAR(255)
);

CREATE TABLE Room (
  RoomNo VARCHAR(10),
  HotelNo VARCHAR(10),
  Type VARCHAR(50),
  Price DECIMAL(10,2),
  PRIMARY KEY (HotelNo, RoomNo),
  FOREIGN KEY (HotelNo) REFERENCES Hotel(HotelNo)
);

CREATE TABLE Booking (
  HotelNo VARCHAR(10),
  GuestNo VARCHAR(10),
  DateFrom DATE,
  DateTo DATE,
  RoomNo VARCHAR(10),
  PRIMARY KEY (HotelNo, GuestNo, DateFrom),
  FOREIGN KEY (HotelNo) REFERENCES Hotel(HotelNo),
  FOREIGN KEY (GuestNo) REFERENCES Guest(GuestNo)
);

-- 3️⃣ Insert sample data
INSERT INTO Hotel VALUES
('H01', 'Grosvenor Hotel', 'London'),
('H02', 'Regent Hotel', 'Manchester'),
('H03', 'Sea View Hotel', 'London');

INSERT INTO Guest VALUES
('G01', 'John Smith', '12 King Street, London'),
('G02', 'Alice Johnson', '45 Queen Road, Manchester'),
('G03', 'Robert Brown', '88 Park Lane, London');

INSERT INTO Room VALUES
('R1', 'H01', 'Single', 75.00),
('R2', 'H01', 'Double', 90.00),
('R3', 'H01', 'Double', 110.00),
('R4', 'H02', 'Family', 130.00),
('R5', 'H02', 'Double', 95.00),
('R6', 'H03', 'Family', 85.00),
('R7', 'H03', 'Double', 60.00),
('R8', 'H03', 'Single', 50.00);

INSERT INTO Booking VALUES
('H01', 'G01', '2025-04-10', '2025-04-15', 'R2'),
('H01', 'G02', '2025-04-12', '2025-04-18', 'R3'),
('H02', 'G03', '2025-04-05', '2025-04-08', 'R4'),
('H03', 'G01', '2025-05-01', '2025-05-03', 'R7');

-- 4️⃣ SQL QUERIES

-- 1. What is the total revenue per night from all double rooms?
SELECT SUM(Price) AS TotalRevenuePerNight
FROM Room
WHERE Type = 'Double';

-- 2. List the details of all rooms at the Grosvenor Hotel,
--    including the name of the guest staying in the room, if occupied.
SELECT r.*, g.GuestName          -- or you can write as SELECT r.RoomNo, r.HotelNo, r.Type, r.Price, g.GuestName
FROM Room r
JOIN Hotel h ON r.HotelNo = h.HotelNo
LEFT JOIN Booking b ON r.HotelNo = b.HotelNo
  AND r.RoomNo = b.RoomNo
  AND CURDATE() BETWEEN b.DateFrom AND b.DateTo
LEFT JOIN Guest g ON b.GuestNo = g.GuestNo
WHERE h.Name = 'Grosvenor Hotel';

-- 3. What is the average number of bookings for each hotel in April?
SELECT HotelNo, AVG(DailyBookings) AS AvgBookingsPerDayInApril
FROM (
  SELECT HotelNo, DateFrom, COUNT(*) AS DailyBookings
  FROM Booking
  WHERE MONTH(DateFrom) = 4
  GROUP BY HotelNo, DateFrom
) AS DailyCounts
GROUP BY HotelNo;

-- 4. Create index on one of the fields and show its performance in query.
CREATE INDEX idx_guest_name ON Guest(GuestName);
EXPLAIN SELECT * FROM Guest WHERE GuestName = 'John Smith';

-- 5. List full details of all hotels.
SELECT * FROM Hotel;

-- 6. List full details of all hotels in London.
SELECT * FROM Hotel WHERE City = 'London';

-- 7. Update the price of all rooms by 5%.
UPDATE Room SET Price = Price * 1.05;

-- 8. List the number of rooms in each hotel in London.
SELECT r.HotelNo, h.Name, COUNT(r.RoomNo) AS NumberOfRooms
FROM Room r
JOIN Hotel h ON r.HotelNo = h.HotelNo
WHERE h.City = 'London'
GROUP BY r.HotelNo, h.Name;

-- 9. List all double or family rooms with a price below £40.00 per night
--    (for testing, using <100 so results are visible)
SELECT *
FROM Room
WHERE (Type = 'Double' OR Type = 'Family')
  AND Price < 100.00
ORDER BY Price ASC;

--  SHORT EXPLANATION OF SQL FUNCTIONS USED

-- CREATE INDEX: Creates an index to improve query performance.
-- EXPLAIN: Displays how the SQL engine executes a query (useful for performance analysis).
-- CURDATE(): Returns the current date from the system.
-- MONTH(): Extracts the month value from a date (used to filter April bookings).
-- USE: Selects the database for the current SQL session.
