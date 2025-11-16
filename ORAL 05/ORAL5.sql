-- Create and use database
CREATE DATABASE DBO5;
USE DBO5;

-- Create Hotel table
CREATE TABLE Hotel (
    HotelNo VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(50)
);

-- Create Guest table
CREATE TABLE Guest (
    GuestNo VARCHAR(10) PRIMARY KEY,
    GuestName VARCHAR(100),
    GuestAddress VARCHAR(255)
);

-- Create Room table
CREATE TABLE Room (
    RoomNo VARCHAR(10),
    HotelNo VARCHAR(10),
    Type VARCHAR(50),
    Price DECIMAL(10,2),
    PRIMARY KEY (HotelNo, RoomNo),
    FOREIGN KEY (HotelNo) REFERENCES Hotel(HotelNo)
);

-- Create Booking table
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

-- Insert sample data into Hotel
INSERT INTO Hotel VALUES 
('H1', 'Grosvenor Hotel', 'London'),
('H2', 'Sea View Hotel', 'Brighton'),
('H3', 'Grand Palace', 'London');

-- Insert sample data into Guest
INSERT INTO Guest VALUES
('G1', 'John Smith', '221B Baker Street, London'),
('G2', 'Mary Brown', '45 Sea Road, Brighton'),
('G3', 'Alice Green', '10 Downing Street, London');

-- Insert sample data into Room
INSERT INTO Room VALUES
('R1', 'H1', 'Single', 50.00),
('R2', 'H1', 'Double', 80.00),
('R3', 'H1', 'Family', 120.00),
('R1', 'H2', 'Double', 70.00),
('R2', 'H2', 'Family', 110.00),
('R1', 'H3', 'Double', 60.00),
('R2', 'H3', 'Family', 100.00);

-- Insert sample data into Booking
INSERT INTO Booking VALUES
('H1', 'G1', '2025-11-01', '2025-11-05', 'R2'),
('H2', 'G2', '2025-08-10', '2025-08-15', 'R1'),
('H3', 'G3', '2025-08-12', '2025-08-20', 'R1');

-- ==========================
-- SQL QUERIES
-- ==========================

-- 1. List full details of all hotels.
SELECT * FROM Hotel;

-- 2. How many hotels are there?
SELECT COUNT(*) AS TotalHotels FROM Hotel;

-- 3. List the price and type of all rooms at the Grosvenor Hotel.
SELECT r.Price, r.Type
FROM Room r
JOIN Hotel h ON r.HotelNo = h.HotelNo
WHERE h.Name = 'Grosvenor Hotel';

-- 4. List the number of rooms in each hotel.
SELECT HotelNo, COUNT(RoomNo) AS NumberOfRooms
FROM Room
GROUP BY HotelNo;

-- 5. List all guests currently staying at the Grosvenor Hotel.
SELECT g.*
FROM Guest g
JOIN Booking b ON g.GuestNo = b.GuestNo
JOIN Hotel h ON b.HotelNo = h.HotelNo
WHERE h.Name = 'Grosvenor Hotel'
AND CURDATE() BETWEEN b.DateFrom AND b.DateTo;

-- 6. List all double or family rooms with a price below £40.00 per night, in ascending order of price.
SELECT *
FROM Room
WHERE (Type = 'Double' OR Type = 'Family')
AND Price < 40.00
ORDER BY Price ASC;

-- 7. How many different guests have made bookings for August?
SELECT COUNT(DISTINCT GuestNo) AS GuestsInAugust
FROM Booking
WHERE MONTH(DateFrom) = 8;

-- 8. What is the total income from bookings for the Grosvenor Hotel today?
SELECT SUM(r.Price) AS TotalIncomeToday
FROM Booking b
JOIN Room r ON b.HotelNo = r.HotelNo AND b.RoomNo = r.RoomNo
JOIN Hotel h ON b.HotelNo = h.HotelNo
WHERE h.Name = 'Grosvenor Hotel'
AND b.DateFrom = CURDATE();

-- 9. What is the most commonly booked room type for each hotel in London?
SELECT h.Name AS HotelName, r.Type, COUNT(*) AS TimesBooked
FROM Booking b
JOIN Room r ON b.HotelNo = r.HotelNo AND b.RoomNo = r.RoomNo
JOIN Hotel h ON b.HotelNo = h.HotelNo
WHERE h.City = 'London'
GROUP BY h.Name, r.Type
ORDER BY h.Name, TimesBooked DESC;

-- 10. Update the price of all rooms by 5%.
UPDATE Room
SET Price = Price + (Price * 0.05);
