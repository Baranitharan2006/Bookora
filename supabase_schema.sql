-- Bookora: Supabase PostgreSQL Schema
-- Run this in the Supabase SQL Editor

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Buses table
CREATE TABLE IF NOT EXISTS buses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    from_city VARCHAR(100) NOT NULL,
    to_city VARCHAR(100) NOT NULL,
    departure TIMESTAMP NOT NULL,
    arrival TIMESTAMP NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    total_seats INTEGER DEFAULT 20
);

-- Bookings table
CREATE TABLE IF NOT EXISTS bookings (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    bus_id INTEGER REFERENCES buses(id) ON DELETE CASCADE,
    seat_number INTEGER NOT NULL CHECK (seat_number BETWEEN 1 AND 20),
    booked_at TIMESTAMP DEFAULT NOW(),
    UNIQUE (bus_id, seat_number)
);

-- Seed data: sample buses
INSERT INTO buses (name, from_city, to_city, departure, arrival, price) VALUES
('Express One',    'New York',    'Boston',        '2026-03-01 08:00', '2026-03-01 12:00', 45.00),
('City Link',      'New York',    'Philadelphia',  '2026-03-01 09:30', '2026-03-01 11:30', 30.00),
('Rapid Transit',  'Boston',      'New York',      '2026-03-01 07:00', '2026-03-01 11:00', 42.00),
('Coastal Cruiser','Los Angeles', 'San Francisco', '2026-03-01 06:00', '2026-03-01 12:30', 55.00),
('Metro Mover',    'Chicago',     'Detroit',       '2026-03-01 10:00', '2026-03-01 14:30', 38.00),
('Sunrise Express','San Francisco','Los Angeles',  '2026-03-01 08:30', '2026-03-01 15:00', 52.00);
