create database project;
use project;

-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    SignupDate DATE
);

-- Drivers Table
CREATE TABLE Drivers (
    DriverID INT PRIMARY KEY,
    Name VARCHAR(100),
    Rating DECIMAL(2,1),
    JoinDate DATE
);

-- Cabs Table
CREATE TABLE Cabs (
    CabID INT PRIMARY KEY,
    DriverID INT,
    VehicleType VARCHAR(20), -- Sedan, SUV, etc.
    LicensePlate VARCHAR(20),
    FOREIGN KEY (DriverID) REFERENCES Drivers(DriverID)
);

-- Bookings Table
CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY,
    CustomerID INT,
    DriverID INT,
    CabID INT,
    PickupLocation VARCHAR(100),
    DropoffLocation VARCHAR(100),
    BookingTime DATETIME,
    TripStartTime DATETIME,
    TripEndTime DATETIME,
    Distance DECIMAL(5,2),
    Fare DECIMAL(8,2),
    Status VARCHAR(20), -- Completed, Canceled, Ongoing
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (DriverID) REFERENCES Drivers(DriverID),
    FOREIGN KEY (CabID) REFERENCES Cabs(CabID)
);

-- Feedback Table
CREATE TABLE Feedback (
    FeedbackID INT PRIMARY KEY,
    BookingID INT,
    CustomerID INT,
    DriverID INT,
    Rating DECIMAL(2,1),
    Comments VARCHAR(255),
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (DriverID) REFERENCES Drivers(DriverID)
);

INSERT INTO Customers (CustomerID, Name, Email, Phone, SignupDate) VALUES
(1, 'Rohan Bohra', 'rohan@gmail.com', '9876543210', '2024-06-10'),
(2, 'Aditi Sharma', 'aditi@gmail.com', '9856743210', '2024-07-15'),
(3, 'Karan Mehta', 'karan@gmail.com', '9821345670', '2024-09-01'),
(4, 'Sneha Patel', 'sneha@gmail.com', '9812345670', '2025-01-20'),
(5, 'Arjun Singh', 'arjun@gmail.com', '9898745632', '2025-03-10'),
(11, 'Neha Joshi', 'neha@gmail.com', '9811122233', '2025-01-05'),
(12, 'Aman Verma', 'aman@gmail.com', '9822233344', '2025-02-10'),
(13, 'Priya Singh', 'priya@gmail.com', '9833344455', '2025-03-15'),
(14, 'Rakesh Gupta', 'rakesh@gmail.com', '9844455566', '2025-04-20'),
(15, 'Sonia Mehta', 'sonia@gmail.com', '9855566677', '2025-05-25');
;

INSERT INTO Drivers (DriverID, Name, Rating, JoinDate) VALUES
(1, 'Rajesh Kumar', 3.0, '2024-03-10'),
(2, 'Manoj Verma', 3.8, '2023-07-22'),
(3, 'Vikram Chauhan', 4.0, '2024-01-12'),
(4, 'Anil Yadav', 4.2, '2023-11-05'),
(5, 'Ravi Singh', 4.1, '2024-06-18'),
(11, 'Deepak Sharma', 2.4, '2024-12-01'),
(12, 'Vikas Rao', 3.7, '2025-01-15'),
(13, 'Kavita Joshi', 2.9, '2025-02-20'),
(14, 'Sunil Yadav', 4.3, '2025-03-05'),
(15, 'Ritu Singh', 4.1, '2025-04-10');


INSERT INTO Cabs (CabID, DriverID, VehicleType, LicensePlate) VALUES
(201, 1, 'Sedan', 'MH12AB1234'),
(202, 2, 'SUV', 'DL10CD5678'),
(203, 3, 'Sedan', 'GJ01XY2233'),
(204, 4, 'SUV', 'RJ14MN9988'),
(205, 5, 'Hatchback', 'UP16PQ4455'),
(211, 11, 'Sedan', 'MH14AB1111'),
(212, 12, 'SUV', 'DL12CD2222'),
(213, 13, 'Hatchback', 'GJ02XY3333'),
(214, 14, 'Sedan', 'RJ15MN4444'),
(215, 15, 'SUV', 'UP17PQ5555');

INSERT INTO Bookings (BookingID, CustomerID, DriverID, CabID, PickupLocation, DropoffLocation, 
                      BookingTime, TripStartTime, TripEndTime, Distance, Fare, Status)
VALUES
-- Older bookings (for customers who will appear in first query)
(101, 1, 1, 201, 'Andheri', 'Bandra', '2025-06-01 09:00:00', '2025-06-01 09:05:00', '2025-06-01 09:25:00', 7.5, 220.00, 'Completed'),
(102, 2, 2, 202, 'Bandra', 'Kurla', '2025-06-10 12:00:00', '2025-06-10 12:07:00', '2025-06-10 12:25:00', 6.0, 180.00, 'Completed'),
(103, 3, 3, 203, 'Thane', 'Powai', '2025-06-15 10:30:00', '2025-06-15 10:40:00', '2025-06-15 11:00:00', 10.5, 280.00, 'Completed'),

-- Recent bookings (customers NOT appearing in first query)
(104, 4, 4, 204, 'Malad', 'Juhu', '2025-09-22 15:00:00', '2025-09-22 15:06:00', '2025-09-22 15:35:00', 8.0, 200.00, 'Completed'),
(105, 5, 5, 205, 'Andheri', 'Santacruz', '2025-10-01 08:30:00', '2025-10-01 08:34:00', '2025-10-01 08:55:00', 5.0, 150.00, 'Completed'),

-- Canceled bookings
(106, 1, 2, 202, 'Powai', 'Ghatkopar', '2025-09-10 11:00:00', NULL, NULL, 6.5, 0.0, 'Canceled'),
(107, 2, 3, 203, 'Juhu', 'Vile Parle', '2025-09-12 09:00:00', NULL, NULL, 4.5, 0.0, 'Canceled'),
(108, 5, 1, 201, 'Kurla', 'Bandra', '2025-10-05 17:00:00', NULL, NULL, 7.0, 0.0, 'Canceled'),

(201, 11, 11, 211, 'Khar', 'Bandra', '2025-08-20 09:15:00', '2025-08-20 09:20:00', '2025-08-20 09:45:00', 7.0, 210.00, 'Completed'),
(202, 12, 11, 211, 'Andheri', 'Powai', '2025-09-05 14:30:00', '2025-09-05 14:35:00', '2025-09-05 15:00:00', 8.5, 250.00, 'Completed'),
(203, 13, 13, 213, 'Borivali', 'Malad', '2025-09-12 10:00:00', '2025-09-12 10:05:00', '2025-09-12 10:30:00', 6.0, 180.00, 'Completed'),
(204, 14, 13, 213, 'Santacruz', 'Vile Parle', '2025-10-01 11:00:00', '2025-10-01 11:05:00', '2025-10-01 11:25:00', 5.5, 160.00, 'Completed'),
(205, 15, 12, 212, 'Ghatkopar', 'Thane', '2025-09-28 08:00:00', '2025-09-28 08:05:00', '2025-09-28 08:30:00', 9.0, 300.00, 'Completed');

INSERT INTO Feedback (FeedbackID, BookingID, CustomerID, DriverID, Rating, Comments) VALUES
(201, 101, 1, 1, 3.0, 'Good ride'),
(202, 102, 2, 2, 3.8, 'Smooth'),
(203, 103, 3, 3, 4.0, 'On time'),

-- Feedback for canceled bookings
(204, 106, 1, 2, NULL, 'Driver late'),
(205, 107, 2, 3, NULL, 'Customer canceled'),
(206, 108, 5, 1, NULL, 'Vehicle issue'),
(301, 201, 11, 11, 2.5, 'Car dirty'),
(302, 202, 12, 11, 2.7, 'Driver rude'),
(303, 203, 13, 13, 2.8, 'Late arrival'),
(304, 204, 14, 13, 2.9, 'Slow drive'),
(305, 205, 15, 12, 3.8, 'Good service');

-- Customer and Booking Analysis
-- 1. Customers with most bookings
SELECT CustomerID, COUNT(*) AS TotalBookings
FROM Bookings
WHERE Status = 'Completed'
GROUP BY CustomerID
ORDER BY TotalBookings DESC
LIMIT 5;

-- 2. Customers with >30% cancellations
SELECT CustomerID,
       SUM(CASE WHEN Status='Canceled' THEN 1 ELSE 0 END)*100.0 / COUNT(*) AS CancelRate
FROM Bookings
GROUP BY CustomerID
HAVING CancelRate > 30;

-- 3. Busiest day of week
SELECT 
    DAYNAME(BookingTime) AS DayOfWeek,
    COUNT(*) AS TotalBookings
FROM 
    Bookings
GROUP BY 
    DAYNAME(BookingTime)
ORDER BY 
    TotalBookings DESC;
    
-- Driver Performance & Efficiency
-- 1. Drivers with avg rating < 3.0 in last 3 months
-- SELECT DriverID, AVG(Rating) AS AvgRating
-- FROM Feedback
-- WHERE BookingID IN (SELECT BookingID FROM Bookings WHERE BookingTime >= DATEADD(MONTH, -3, GETDATE()))
-- GROUP BY DriverID
-- HAVING AVG(Rating) < 3.0;

SELECT DriverID, AVG(Rating) AS AvgRating
FROM Feedback
WHERE BookingID IN (
    SELECT BookingID 
    FROM Bookings
    WHERE BookingTime >= DATE_SUB(NOW(), INTERVAL 3 MONTH)
)
GROUP BY DriverID
HAVING AVG(Rating) < 3.0;

-- 2. Top 5 drivers by longest trips
SELECT DriverID, SUM(Distance) AS TotalDistance
FROM Bookings
WHERE Status='Completed'
GROUP BY DriverID
ORDER BY TotalDistance DESC
LIMIT 5;

-- 3. Drivers with high % cancellations
SELECT DriverID,
       SUM(CASE WHEN Status='Canceled' THEN 1 ELSE 0 END)*100.0 / COUNT(*) AS CancelRate
FROM Bookings
GROUP BY DriverID
HAVING CancelRate > 30;

-- Revenue & Business Metrics
-- 1. Revenue in last 6 months
-- SELECT SUM(Fare) AS TotalRevenue
-- FROM Bookings
-- WHERE Status='Completed'
-- AND BookingTime >= DATEADD(MONTH, -6, GETDATE());
SELECT SUM(Fare) AS TotalRevenue
FROM Bookings
WHERE Status = 'Completed'
AND BookingTime >= DATE_SUB(NOW(), INTERVAL 6 MONTH);

-- 2. Top 3 most traveled routes
SELECT PickupLocation, DropoffLocation, COUNT(*) AS TripCount
FROM Bookings
WHERE Status='Completed'
GROUP BY PickupLocation, DropoffLocation
ORDER BY TripCount DESC
LIMIT 3;

-- 3. Correlation: higher-rated drivers & trips
SELECT d.DriverID, AVG(f.Rating) AS AvgDriverRating, COUNT(b.BookingID) AS TripsCompleted, SUM(b.Fare) AS TotalEarnings
FROM Drivers d
JOIN Bookings b ON d.DriverID = b.DriverID
JOIN Feedback f ON f.BookingID = b.BookingID
WHERE b.Status='Completed'
GROUP BY d.DriverID
ORDER BY AvgDriverRating DESC;

-- Operational Efficiency & Optimization
-- 1. Average waiting time by pickup location
-- SELECT PickupLocation, AVG(DATEDIFF(MINUTE, BookingTime, TripStartTime)) AS AvgWaitTime
-- FROM Bookings
-- WHERE Status='Completed'
-- GROUP BY PickupLocation;
SELECT PickupLocation, 
       AVG(TIMESTAMPDIFF(MINUTE, BookingTime, TripStartTime)) AS AvgWaitTime
FROM Bookings
WHERE Status = 'Completed'
GROUP BY PickupLocation;


-- 2. Common cancellation reasons
SELECT Comments, COUNT(*) AS CountReason
FROM Feedback
JOIN Bookings ON Feedback.BookingID = Bookings.BookingID
WHERE Bookings.Status='Canceled'
GROUP BY Comments
ORDER BY CountReason DESC;

-- 3. Revenue from short trips (<5 km for example)
SELECT CASE WHEN Distance < 5 THEN 'Short' ELSE 'Long' END AS TripType,
       SUM(Fare) AS Revenue
FROM Bookings
WHERE Status='Completed'
GROUP BY CASE WHEN Distance < 5 THEN 'Short' ELSE 'Long' END;

-- Comparative & Predictive Analysis
-- 1. Sedan vs SUV revenue
SELECT c.VehicleType, SUM(b.Fare) AS Revenue
FROM Bookings b
JOIN Cabs c ON b.CabID = c.CabID
WHERE b.Status='Completed'
GROUP BY c.VehicleType;

-- 2. Customers likely to leave (last booking > 90 days ago)

SELECT CustomerID, MAX(BookingTime) AS LastBooking
FROM Bookings
GROUP BY CustomerID
HAVING MAX(BookingTime) < DATE_SUB(NOW(), INTERVAL 90 DAY);


-- 3. Weekend vs weekday bookings

SELECT 
    CASE 
        WHEN DAYOFWEEK(BookingTime) IN (1,7) THEN 'Weekend'  -- 1 = Sunday, 7 = Saturday
        ELSE 'Weekday' 
    END AS DayType,
    COUNT(*) AS TotalBookings
FROM Bookings
GROUP BY 
    CASE 
        WHEN DAYOFWEEK(BookingTime) IN (1,7) THEN 'Weekend'
        ELSE 'Weekday' 
    END;