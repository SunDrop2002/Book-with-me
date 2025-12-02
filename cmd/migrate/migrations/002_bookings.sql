CREATE SCHEMA IF NOT EXISTS booking;

CREATE TABLE booking.bookings (
    id SERIAL PRIMARY KEY,
    hotel_id INT NOT NULL REFERENCES booking.hotels(id) ON DELETE CASCADE,
    user_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_price NUMERIC(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);