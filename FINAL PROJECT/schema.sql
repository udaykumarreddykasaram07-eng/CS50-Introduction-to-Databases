-- HOTEL MANAGEMENT SYSTEM
-- SQLite schema for a professional hotel operations database

-- 1. hotels: Represents each physical hotel property
CREATE TABLE hotels (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    address TEXT NOT NULL,
    city TEXT NOT NULL,
    country TEXT NOT NULL,
    star_rating INTEGER NOT NULL CHECK (star_rating BETWEEN 1 AND 5)
);

-- 2. room_types: Reusable room categories (e.g., Standard, Deluxe)
-- Shared across hotels to avoid redundancy
CREATE TABLE room_types (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    base_price REAL NOT NULL,
    max_occupancy INTEGER NOT NULL CHECK (max_occupancy > 0)
);

-- 3. rooms: Individual rooms within a hotel
-- Status: 'available', 'occupied', 'cleaning'
CREATE TABLE rooms (
    id INTEGER PRIMARY KEY,
    hotel_id INTEGER NOT NULL,
    room_type_id INTEGER NOT NULL,
    room_number TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('available', 'occupied', 'cleaning')),
    FOREIGN KEY (hotel_id) REFERENCES hotels(id) ON DELETE CASCADE,
    FOREIGN KEY (room_type_id) REFERENCES room_types(id) ON DELETE CASCADE
);

-- 4. guests: People who stay at the hotel
-- Email is unique to prevent duplicate accounts
CREATE TABLE guests (
    id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    phone TEXT,
    loyalty_tier TEXT NOT NULL DEFAULT 'regular' CHECK (loyalty_tier IN ('regular', 'silver', 'gold'))
);

-- 5. reservations: Bookings for rooms
-- Enforces check_out > check_in and valid statuses
CREATE TABLE reservations (
    id INTEGER PRIMARY KEY,
    guest_id INTEGER NOT NULL,
    room_id INTEGER NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL CHECK (check_out > check_in),
    status TEXT NOT NULL DEFAULT 'confirmed' CHECK (status IN ('confirmed', 'checked_in', 'checked_out', 'cancelled')),
    FOREIGN KEY (guest_id) REFERENCES guests(id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
);

-- 6. payments: Financial transactions for reservations
-- Tracks amount, method, and status of payments
CREATE TABLE payments (
    id INTEGER PRIMARY KEY,
    reservation_id INTEGER NOT NULL,
    amount REAL NOT NULL CHECK (amount >= 0),
    payment_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    method TEXT NOT NULL CHECK (method IN ('cash', 'credit_card', 'debit_card', 'online')),
    status TEXT NOT NULL DEFAULT 'completed',
    FOREIGN KEY (reservation_id) REFERENCES reservations(id) ON DELETE CASCADE
);

-- 7. housekeeping_logs: Records of room cleaning
-- Tracks who cleaned a room and when
CREATE TABLE housekeeping_logs (
    id INTEGER PRIMARY KEY,
    room_id INTEGER NOT NULL,
    staff_name TEXT NOT NULL,
    cleaned_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
);

-- INDEXES FOR PERFORMANCE

-- Speed up room availability checks by hotel and status
CREATE INDEX idx_rooms_hotel_status ON rooms(hotel_id, status);

-- Optimize date-range queries for reservations
CREATE INDEX idx_reservations_dates ON reservations(check_in, check_out);

-- Fast guest lookup by email
CREATE INDEX idx_guests_email ON guests(email);

-- VIEWS FOR COMMON OPERATIONS

-- Current stays: Guests who are checked in
CREATE VIEW current_stays AS
SELECT
    g.first_name || ' ' || g.last_name AS guest_name,
    h.name AS hotel_name,
    r.room_number,
    res.check_in,
    res.check_out
FROM reservations res
JOIN guests g ON res.guest_id = g.id
JOIN rooms r ON res.room_id = r.id
JOIN hotels h ON r.hotel_id = h.id
WHERE res.status = 'checked_in';

-- Room availability: All available rooms
CREATE VIEW room_availability AS
SELECT
    h.name AS hotel_name,
    rt.name AS room_type,
    r.room_number,
    rt.base_price
FROM rooms r
JOIN hotels h ON r.hotel_id = h.id
JOIN room_types rt ON r.room_type_id = rt.id
WHERE r.status = 'available';

-- Revenue summary: Total revenue by month
CREATE VIEW revenue_summary AS
SELECT
    strftime('%Y-%m', payment_date) AS month,
    SUM(amount) AS total_revenue
FROM payments
WHERE status = 'completed'
GROUP BY month
ORDER BY month;
