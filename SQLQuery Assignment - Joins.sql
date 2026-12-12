
CREATE TABLE Guests (
    GuestID INT,
    GuestName VARCHAR(50),
    City VARCHAR(40)
);

CREATE TABLE Bookings (
    BookingID INT,
    GuestID INT,
    BookingDate DATE,
    StaffID INT
);

CREATE TABLE Rooms (
    RoomID INT,
    RoomType VARCHAR(40),
    Rate DECIMAL(10,2)
);

CREATE TABLE BookingRooms (
    BookingRoomID INT,
    BookingID INT,
    RoomID INT,
    Nights INT
);

CREATE TABLE Staff (
    StaffID INT,
    StaffName VARCHAR(50),
    ManagerID INT
);
GO

-- Part B: Insert Sample Records
INSERT INTO Guests (GuestID, GuestName, City) VALUES
(1, 'Aarav Mehta', 'Mumbai'),
(2, 'Sara Khan', 'Pune'),
(3, 'Rohan Das', 'Delhi'),
(4, 'Meera Shah', 'Bengaluru'),
(5, 'Kabir Patel', 'Chennai'),
(6, 'Anaya Roy', 'Hyderabad');

INSERT INTO Bookings (BookingID, GuestID, BookingDate, StaffID) VALUES
(101, 1, '2026-02-05', 1),
(102, 2, '2026-02-08', 2),
(103, 1, '2026-02-12', 2),
(104, 3, '2026-02-15', 3),
(105, 999, '2026-02-18', 1),
(106, 5, '2026-02-20', 3);

INSERT INTO Rooms (RoomID, RoomType, Rate) VALUES
(201, 'Standard', 2500.00),
(202, 'Deluxe', 4000.00),
(203, 'Suite', 7500.00),
(204, 'Family', 6000.00),
(205, 'Standard', 2800.00),
(206, 'Penthouse', 12000.00);

INSERT INTO BookingRooms (BookingRoomID, BookingID, RoomID, Nights) VALUES
(1, 101, 201, 2),
(2, 101, 202, 1),
(3, 102, 203, 3),
(4, 103, 204, 2),
(5, 104, 202, 1),
(6, 106, 205, 4),
(7, 105, 201, 1);

INSERT INTO Staff (StaffID, StaffName, ManagerID) VALUES
(1, 'Neha', NULL),
(2, 'Rahul', 1),
(3, 'Isha', 1),
(4, 'Kabir', 2);


-- Q1- Question 1: Display the guest name, booking ID, and booking date for guests who have made bookings.

SELECT g.GuestName, b.BookingID, b.BookingDate
FROM Guests g
INNER JOIN Bookings b ON g.GuestID = b.GuestID;

-- q2- Question 2: Display each booking ID along with the name of the staff member who handled that booking.

SELECT b.BookingID, s.StaffName
FROM Bookings b
INNER JOIN Staff s ON b.StaffID = s.StaffID;

--Question 3: Display all guests and their booking IDs. Guests who have not made any bookings must also appear in the reult

SELECT g.GuestName, b.BookingID
FROM Guests g
LEFT JOIN Bookings b ON g.GuestID = b.GuestID;

-- Question 4: Display all guests and all bookings, including bookings that do not have a matching guest record.

SELECT g.GuestName, b.BookingID, b.BookingDate
FROM Guests g
FULL OUTER JOIN Bookings b ON g.GuestID = b.GuestID;


-- Question 5: Display the room type, booking ID, and number of nights for every room included in a booking.
SELECT r.RoomType, br.BookingID, br.Nights
FROM Rooms r
INNER JOIN BookingRooms br ON r.RoomID = br.RoomID;

-- Question 6: Display all rooms along with their booking room IDs. Rooms that have never been booked must also appear.
SELECT r.RoomID, r.RoomType, br.BookingRoomID
FROM Rooms r
LEFT JOIN BookingRooms br ON r.RoomID = br.RoomID;

-- Question 7: Display each staff member's name along with their manager's name.
SELECT s1.StaffName AS StaffName, s2.StaffName AS ManagerName
FROM Staff s1
LEFT JOIN Staff s2 ON s1.ManagerID = s2.StaffID;

-- Question 8: Display every possible combination of guest names and room types.
SELECT g.GuestName, r.RoomType
FROM Guests g
CROSS JOIN Rooms r;

-- Question 9: Display the guest name, booking ID, booking date, and staff member's name for each booking.
SELECT g.GuestName, b.BookingID, b.BookingDate, s.StaffName
FROM Bookings b
INNER JOIN Guests g ON b.GuestID = g.GuestID
INNER JOIN Staff s ON b.StaffID = s.StaffID;

-- Question 10: Display the booking ID, room type, room rate, and number of nights for every booked room.
SELECT br.BookingID, r.RoomType, r.Rate, br.Nights
FROM BookingRooms br
INNER JOIN Rooms r ON br.RoomID = r.RoomID;

-- Question 11: Display the guest name, room type, and number of nights for every room booked by each guest.
SELECT g.GuestName, r.RoomType, br.Nights
FROM Guests g
INNER JOIN Bookings b ON g.GuestID = b.GuestID
INNER JOIN BookingRooms br ON b.BookingID = br.BookingID
INNER JOIN Rooms r ON br.RoomID = r.RoomID;

-- Question 12: Display the guest name, booking ID, and booking date for bookings made by guests from Mumbai or Pune.
SELECT g.GuestName, b.BookingID, b.BookingDate
FROM Guests g
INNER JOIN Bookings b ON g.GuestID = b.GuestID
WHERE g.City IN ('Mumbai', 'Pune');
