-- CLINICS TABLE
CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

-- CUSTOMERS TABLE
CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(15)
);

-- CLINIC SALES TABLE
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime TIMESTAMP,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- EXPENSES TABLE
CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(255),
    amount DECIMAL(10,2),
    datetime TIMESTAMP,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- Duplicate Data Insertion
INSERT INTO clinics VALUES
('c1', 'City Care Clinic', 'Hyderabad', 'Telangana', 'India'),
('c2', 'Sunrise Health Center', 'Bangalore', 'Karnataka', 'India'),
('c3', 'Green Life Clinic', 'Chennai', 'Tamil Nadu', 'India'),
('c4', 'Apollo Mini', 'Hyderabad', 'Telangana', 'India'),
('c5', 'Wellness Point', 'Bangalore', 'Karnataka', 'India');

INSERT INTO customer VALUES
('u1', 'Ravi Kumar', '9876543210'),
('u2', 'Sneha Reddy', '9123456780'),
('u3', 'Arjun Mehta', '9988776655'),
('u4', 'Priya Sharma', '9012345678'),
('u5', 'Kiran Rao', '9090909090');

INSERT INTO clinic_sales VALUES
('o1', 'u1', 'c1', 2000, '2021-01-10 10:00:00', 'online'),
('o2', 'u2', 'c1', 1500, '2021-02-15 11:00:00', 'offline'),
('o3', 'u3', 'c2', 3000, '2021-02-20 09:30:00', 'online'),
('o4', 'u1', 'c2', 2500, '2021-03-05 14:00:00', 'app'),
('o5', 'u4', 'c3', 1800, '2021-03-10 16:00:00', 'offline'),
('o6', 'u5', 'c3', 2200, '2021-04-12 12:00:00', 'online'),
('o7', 'u2', 'c4', 2700, '2021-04-18 10:30:00', 'app'),
('o8', 'u3', 'c5', 3200, '2021-05-01 09:00:00', 'offline'),
('o9', 'u4', 'c1', 2100, '2021-05-15 15:00:00', 'online'),
('o10', 'u5', 'c2', 2800, '2021-06-20 13:00:00', 'app');

INSERT INTO expenses VALUES
('e1', 'c1', 'Rent', 1000, '2021-01-05 00:00:00'),
('e2', 'c1', 'Staff Salary', 1200, '2021-02-05 00:00:00'),

('e3', 'c2', 'Equipment', 1500, '2021-02-10 00:00:00'),
('e4', 'c2', 'Maintenance', 800, '2021-03-15 00:00:00'),

('e5', 'c3', 'Medicines', 900, '2021-03-01 00:00:00'),
('e6', 'c3', 'Utilities', 700, '2021-04-01 00:00:00'),

('e7', 'c4', 'Rent', 1100, '2021-04-01 00:00:00'),
('e8', 'c5', 'Staff Salary', 1300, '2021-05-01 00:00:00');