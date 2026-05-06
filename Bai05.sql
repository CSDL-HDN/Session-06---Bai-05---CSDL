CREATE DATABASE ss06_bai05;
USE ss06_bai05;

-- 1. Tạo bảng Rooms
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

-- 2. Tạo bảng Bookings
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    room_id INT
);

INSERT INTO Rooms (room_id, room_name) VALUES
(1, 'Phòng Standard 101'),
(2, 'Phòng Standard 102'),
(3, 'Phòng Deluxe 201'),
(4, 'Phòng Suite 301');

INSERT INTO Bookings (booking_id, room_id) VALUES
(1001, 1),
(1002, 3),
(1003, 1);

SELECT 
    r.room_id, 
    r.room_name
FROM Rooms r
LEFT JOIN Bookings b ON r.room_id = b.room_id
WHERE b.room_id IS NULL;