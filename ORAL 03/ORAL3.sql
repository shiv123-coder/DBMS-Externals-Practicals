-- 1. Create and Use Database
CREATE DATABASE DBO3;
USE DBO3;

-- 2. Create Tables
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
    Price DECIMAL(10, 2),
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

-- INSERT SAMPLE DATA
-- Hotels
INSERT INTO Hotel VALUES 
('H01', 'Grosvenor Hotel', 'London'),
('H02', 'Regent Hotel', 'Manchester'),
('H03', 'Sea View Hotel', 'London'),
('H04', 'Hilltop Resort', 'Birmingham');

-- Guests
INSERT INTO Guest VALUES 
('G01', 'John Smith', '12 King Street, London'),
('G02', 'Alice Johnson', '45 Queen Road, Manchester'),
('G03', 'Robert Brown', '88 Park Lane, London'),
('G04', 'Emma Davis', '5 Hill View, Birmingham');

-- Rooms
INSERT INTO Room VALUES
('R1', 'H01', 'Single', 100.00),
('R2', 'H01', 'Double', 150.00),
('R3', 'H02', 'Single', 90.00),
('R4', 'H02', 'Suite', 200.00),
('R5', 'H03', 'Double', 180.00),
('R6', 'H03', 'Single', 120.00),
('R7', 'H04', 'Suite', 250.00);

-- Bookings
INSERT INTO Booking VALUES
('H01', 'G01', '2025-10-28', '2025-11-05', 'R1'),
('H01', 'G03', '2025-11-01', '2025-11-06', 'R2'),
('H02', 'G02', '2025-11-02', '2025-11-07', 'R3'),
('H04', 'G04', '2025-11-03', '2025-11-10', 'R7');

-- SQL QUERIES

-- 1. List full details of all hotels.
SELECT * 
FROM Hotel;

-- 2. How many hotels are there?
SELECT COUNT(*) AS TotalHotels
FROM Hotel;

-- 3. List the price and type of all rooms at the Grosvenor Hotel.
SELECT r.Price, r.Type
FROM Room r
JOIN Hotel h ON r.HotelNo = h.HotelNo
WHERE h.Name = 'Grosvenor Hotel';

-- 4. List the number of rooms in each hotel.
SELECT HotelNo, COUNT(RoomNo) AS NumberOfRooms
FROM Room
GROUP BY HotelNo;

-- 5. Update the price of all rooms by 5%.
UPDATE Room
SET Price = Price * 1.05;

-- 6. List full details of all hotels in London.
SELECT *
FROM Hotel
WHERE City = 'London';

-- 7. What is the average price of a room?
SELECT AVG(Price) AS AverageRoomPrice
FROM Room;

-- 8. List all guests currently staying at the Grosvenor Hotel.
-- (Assuming current date = CURDATE())
SELECT g.*
FROM Guest g
JOIN Booking b ON g.GuestNo = b.GuestNo
JOIN Hotel h ON b.HotelNo = h.HotelNo
WHERE h.Name = 'Grosvenor Hotel'
  AND CURDATE() BETWEEN b.DateFrom AND b.DateTo;

-- 9. List the number of rooms in each hotel in London.
SELECT r.HotelNo, h.Name, COUNT(r.RoomNo) AS NumberOfRooms
FROM Room r
JOIN Hotel h ON r.HotelNo = h.HotelNo
WHERE h.City = 'London'
GROUP BY r.HotelNo, h.Name;

-- 10. Create one view on above database and query it.
CREATE VIEW LondonHotels AS
SELECT *
FROM Hotel
WHERE City = 'London';

SELECT *
FROM LondonHotels;
