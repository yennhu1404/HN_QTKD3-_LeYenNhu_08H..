CREATE DATABASE HotelManagement;
USE HotelManagement;
CREATE TABLE Customers (
    CustomerId VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    IdentityCard VARCHAR(20) UNIQUE,
    PhoneNumber VARCHAR(15)
);
CREATE TABLE Rooms (
    RoomId VARCHAR(10) PRIMARY KEY,
    RoomType ENUM('Standard', 'VIP', 'Suite') DEFAULT 'Standard',
    Price DECIMAL(10,2),
    Capacity INT
);
CREATE TABLE Bookings (
    CustomerId VARCHAR(10),
    RoomId VARCHAR(10),
    CheckInDate DATE,
    CheckOutDate DATE,
    Deposit DECIMAL(10,2),
    PRIMARY KEY (CustomerId, RoomId),
    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId),
    FOREIGN KEY (RoomId) REFERENCES Rooms(RoomId)
);

INSERT INTO Customers VALUES
('KH001', 'Nguyen Van Hung', '123456789', '0901111111'),
('KH002', 'Tran Thi Mai',   '987654321', '0902222222'),
('KH003', 'Le Van Long',    '111222333', '0903333333'),
('KH004', 'Pham Thi Lan',   '444555666', '0904444444'),
('KH005', 'Hoang Van Dat',  '777888999', '0905555555');

INSERT INTO Rooms VALUES
('P101', 'Standard', 500.00, 2),
('P102', 'Standard', 500.00, 2),
('P201', 'VIP',      1000.00, 4);

INSERT INTO Bookings VALUES
('KH001', 'P101', '2023-12-01', '2023-12-05', 200.00),
('KH001', 'P201', '2023-12-10', '2023-12-12', 500.00),
('KH002', 'P102', '2023-12-05', '2023-12-08', 200.00),
('KH003', 'P201', '2023-12-15', '2023-12-20', 500.00),
('KH004', 'P101', '2023-12-20', '2023-12-25', 100.00),
('KH004', 'P102', '2023-12-25', '2023-12-28', 100.00),
('KH005', 'P201', '2023-12-28', '2024-01-02', 600.00);

UPDATE Rooms
SET Price = 1200.00
WHERE RoomId = 'P201';

UPDATE Bookings
SET CheckOutDate = '2023-12-06'
WHERE CustomerId = 'KH001' AND RoomId = 'P101';

DELETE FROM Bookings
WHERE CustomerId = 'KH004' AND RoomId = 'P102';

SELECT RoomId, Price, Capacity
FROM Rooms
WHERE RoomType = 'Standard';

SELECT FullName, PhoneNumber
FROM Customers
WHERE PhoneNumber LIKE '090%';

SELECT CustomerId, RoomId, Deposit
FROM Bookings
WHERE Deposit > 400;

SELECT *
FROM Customers
WHERE FullName LIKE '%Van%';

SELECT *
FROM Bookings
ORDER BY CheckInDate ASC;

SELECT *
FROM Rooms
ORDER BY Price DESC
LIMIT 1;


​​​











