-- USERS TABLE
CREATE TABLE users (
    user_id VARCHAR(50),
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address TEXT
);

-- BOOKINGS TABLE
CREATE TABLE bookings (
    booking_id VARCHAR(50),
    booking_date TIMESTAMP,
    room_no VARCHAR(50),
    user_id VARCHAR(50)
);

-- ITEMS TABLE
CREATE TABLE items (
    item_id VARCHAR(50),
    item_name VARCHAR(100),
    item_rate INT
);

-- BOOKING COMMERCIALS
CREATE TABLE booking_commercials (
    id VARCHAR(50),
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date TIMESTAMP,
    item_id VARCHAR(50),
    item_quantity FLOAT
);


INSERT INTO users VALUES
('u1','John Doe','9876543210','john@example.com','Address 1'),
('u2','Jane Doe','9876543211','jane@example.com','Address 2');

INSERT INTO bookings VALUES
('b1','2021-11-10 10:00:00','r1','u1'),
('b2','2021-11-15 12:00:00','r2','u2');

INSERT INTO items VALUES
('i1','Tawa Paratha',18),
('i2','Mix Veg',89);

INSERT INTO booking_commercials VALUES
('c1','b1','bill1','2021-11-10 12:00:00','i1',2),
('c2','b1','bill1','2021-11-10 12:00:00','i2',1);

INSERT INTO bookings VALUES
('b3','2021-10-05 09:00:00','r3','u1');

INSERT INTO booking_commercials VALUES
('c3','b3','bill2','2021-10-05 10:00:00','i1',50),
('c4','b3','bill2','2021-10-05 10:00:00','i2',20);

INSERT INTO bookings VALUES
('b4','2021-11-20 14:00:00','r4','u2');

INSERT INTO booking_commercials VALUES
('c5','b4','bill3','2021-11-20 15:00:00','i1',1),
('c6','b4','bill3','2021-11-20 15:00:00','i2',1);