-- USERS TABLE
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address VARCHAR(255)
);

-- BOOKINGS TABLE
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date TIMESTAMP,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- ITEMS TABLE
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

-- BOOKING COMMERCIALS TABLE
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date TIMESTAMP,
    item_id VARCHAR(50),
    item_quantity INT,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- Duplicate Data Insertion
INSERT INTO users VALUES
('u1', 'John Doe', '9876543210', 'john@example.com', 'Street A, City X'),
('u2', 'Alice Smith', '9123456780', 'alice@example.com', 'Street B, City Y'),
('u3', 'Bob Johnson', '9988776655', 'bob@example.com', 'Street C, City Z');

INSERT INTO bookings VALUES
('b1', '2021-10-05 10:00:00', 'R101', 'u1'),
('b2', '2021-10-20 12:00:00', 'R102', 'u2'),
('b3', '2021-11-10 09:30:00', 'R103', 'u1'),
('b4', '2021-11-15 14:00:00', 'R104', 'u3'),
('b5', '2021-12-01 08:45:00', 'R105', 'u2');

INSERT INTO items VALUES
('i1', 'Tawa Paratha', 18),
('i2', 'Paneer Butter Masala', 150),
('i3', 'Veg Biryani', 120),
('i4', 'Chicken Curry', 200),
('i5', 'Tea', 10);

INSERT INTO booking_commercials VALUES
('bc1', 'b1', 'bill1', '2021-10-05 11:00:00', 'i1', 5),
('bc2', 'b1', 'bill1', '2021-10-05 11:00:00', 'i2', 2),

('bc3', 'b2', 'bill2', '2021-10-20 13:00:00', 'i3', 3),
('bc4', 'b2', 'bill2', '2021-10-20 13:00:00', 'i5', 10),

('bc5', 'b3', 'bill3', '2021-11-10 10:30:00', 'i4', 2),
('bc6', 'b3', 'bill3', '2021-11-10 10:30:00', 'i1', 6),

('bc7', 'b4', 'bill4', '2021-11-15 15:00:00', 'i2', 4),
('bc8', 'b4', 'bill4', '2021-11-15 15:00:00', 'i3', 2),

('bc9', 'b5', 'bill5', '2021-12-01 09:30:00', 'i4', 3),
('bc10', 'b5', 'bill5', '2021-12-01 09:30:00', 'i5', 8);

