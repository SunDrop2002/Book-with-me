CREATE SCHEMA IF NOT EXISTS booking;

CREATE TABLE booking.hotels (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT NOT NULL,
    price_per_night NUMERIC(10,2) NOT NULL,
    available_rooms INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);