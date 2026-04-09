CREATE TABLE clinics (
    cid VARCHAR(50),
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customer (
    uid VARCHAR(50),
    name VARCHAR(100),
    mobile VARCHAR(15)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50),
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount INT,
    datetime TIMESTAMP,
    sales_channel VARCHAR(50)
);

CREATE TABLE expenses (
    eid VARCHAR(50),
    cid VARCHAR(50),
    description TEXT,
    amount INT,
    datetime TIMESTAMP
);


INSERT INTO clinics VALUES
('c1','Clinic A','Hyderabad','Telangana','India');

INSERT INTO customer VALUES
('u1','John Doe','9876543210');

INSERT INTO clinic_sales VALUES
('o1','u1','c1',2000,'2021-09-10 10:00:00','online');

INSERT INTO expenses VALUES
('e1','c1','medical supplies',500,'2021-09-10 09:00:00');

INSERT INTO clinics VALUES
('c2','Clinic B','Hyderabad','Telangana','India');

INSERT INTO clinic_sales VALUES
('o2','u1','c2',1000,'2021-09-10 11:00:00','offline');

INSERT INTO expenses VALUES
('e2','c2','equipment',800,'2021-09-10 10:00:00');