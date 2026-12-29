-- Exercise 2: Normalize an Airline Database (3NF)
--
-- Functional dependencies found in the raw table:
--   customer name   -> customer status, total customer mileage
--   flight number   -> aircraft, flight mileage
--   aircraft name   -> total aircraft seats
-- Each raw row is one booking (a customer on a flight). The same customer can book the
-- same flight several times, so bookings get their own surrogate key.
--
-- Decomposition: customers, aircrafts, flights, bookings

CREATE DATABASE IF NOT EXISTS lab_airline;
USE lab_airline;

DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS flights;
DROP TABLE IF EXISTS aircrafts;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(100) NOT NULL UNIQUE,
    status        VARCHAR(10)  NOT NULL DEFAULT 'None' CHECK (status IN ('None', 'Silver', 'Gold')),
    total_mileage INT          NOT NULL DEFAULT 0 CHECK (total_mileage >= 0)
);

CREATE TABLE aircrafts (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL UNIQUE,
    total_seats INT         NOT NULL CHECK (total_seats > 0)
);

CREATE TABLE flights (
    flight_number VARCHAR(10) PRIMARY KEY,
    aircraft_id   INT         NOT NULL,
    mileage       INT         NOT NULL CHECK (mileage > 0),
    CONSTRAINT fk_flights_aircraft FOREIGN KEY (aircraft_id) REFERENCES aircrafts (id)
);

CREATE TABLE bookings (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    customer_id   INT         NOT NULL,
    flight_number VARCHAR(10) NOT NULL,
    CONSTRAINT fk_bookings_customer FOREIGN KEY (customer_id)   REFERENCES customers (id),
    CONSTRAINT fk_bookings_flight   FOREIGN KEY (flight_number) REFERENCES flights (flight_number)
);

-- Indexes for the GROUP BY / filter queries in Exercise 3
-- (foreign keys already get an index on bookings.customer_id and bookings.flight_number)
CREATE INDEX idx_customers_status ON customers (status);
CREATE INDEX idx_flights_mileage  ON flights (mileage);

-- Step 4: sample data
INSERT INTO customers (id, name, status, total_mileage) VALUES
    (1, 'Agustine Riviera', 'Silver', 115235),
    (2, 'Alaina Sepulvida', 'None',     6008),
    (3, 'Tom Jones',        'Gold',   205767),
    (4, 'Sam Rio',          'None',     2653),
    (5, 'Jessica James',    'Silver', 127656),
    (6, 'Ana Janco',        'Silver', 136773),
    (7, 'Jennifer Cortez',  'Gold',   300582),
    (8, 'Christian Janco',  'Silver',  14642);

INSERT INTO aircrafts (id, name, total_seats) VALUES
    (1, 'Boeing 747',  400),
    (2, 'Airbus A330', 236),
    (3, 'Boeing 777',  264);

INSERT INTO flights (flight_number, aircraft_id, mileage) VALUES
    ('DL143', 1,  135),
    ('DL122', 2, 4370),
    ('DL53',  3, 2078),
    ('DL222', 3, 1765),
    ('DL37',  1,  531);

-- One row per row of the raw table (17 bookings), in the original order
INSERT INTO bookings (customer_id, flight_number) VALUES
    (1, 'DL143'),  -- Agustine Riviera
    (1, 'DL122'),  -- Agustine Riviera
    (2, 'DL122'),  -- Alaina Sepulvida
    (1, 'DL143'),  -- Agustine Riviera
    (3, 'DL122'),  -- Tom Jones
    (3, 'DL53'),   -- Tom Jones
    (1, 'DL143'),  -- Agustine Riviera
    (4, 'DL143'),  -- Sam Rio
    (1, 'DL143'),  -- Agustine Riviera
    (3, 'DL222'),  -- Tom Jones
    (5, 'DL143'),  -- Jessica James
    (4, 'DL143'),  -- Sam Rio
    (6, 'DL222'),  -- Ana Janco
    (7, 'DL222'),  -- Jennifer Cortez
    (5, 'DL122'),  -- Jessica James
    (4, 'DL37'),   -- Sam Rio
    (8, 'DL222');  -- Christian Janco
