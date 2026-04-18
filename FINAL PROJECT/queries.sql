-- HOTEL MANAGEMENT SYSTEM
-- Common operational queries for hotel staff

-- 1. CHECK ROOM AVAILABILITY
-- Find all available rooms at "Grand Plaza" for June 10–15, 2025
SELECT
    r.room_number,
    rt.name AS room_type,
    rt.base_price
FROM rooms r
JOIN room_types rt ON r.room_type_id = rt.idye
JOIN hotels h ON r.hotel_id = h.id
WHERE h.name = 'Grand Plaza'
  AND r.status = 'available'
  AND r.id NOT IN (
      SELECT room_id
      FROM reservations
      WHERE status IN ('confirmed', 'checked_in')
        AND check_in < '2025-06-15'
        AND check_out > '2025-06-10'
  );

-- 2. CREATE A NEW RESERVATION
-- Book room for guest "Uday" from June 10–12, 2025
INSERT INTO reservations (guest_id, room_id, check_in, check_out, status)
VALUES (1, 1, '2025-06-10', '2025-06-12', 'confirmed');

-- 3. CHECK IN A GUEST
-- Update reservation #1 to "checked_in" and room status to "occupied"
UPDATE reservations
SET status = 'checked_in'
WHERE id = 1;

UPDATE rooms
SET status = 'occupied'
WHERE id = 1;

-- 4. CHECK OUT A GUEST
-- Update reservation #1 to "checked_out" and room status to "cleaning"
UPDATE reservations
SET status = 'checked_out'
WHERE id = 1;

UPDATE rooms
SET status = 'cleaning'
WHERE id = 1;

-- 5. RECORD A PAYMENT
-- Record a $250 credit card payment for reservation #1
INSERT INTO payments (reservation_id, amount, method, status)
VALUES (1, 250.00, 'credit_card', 'completed');

-- 6. VIEW CURRENT STAYS
-- See all guests currently checked in (uses pre-built view)
SELECT * FROM current_stays;

-- 7. VIEW MONTHLY REVENUE
-- See total revenue for May 2025 (uses pre-built view)
SELECT * FROM revenue_summary
WHERE month = '2025-05';

-- 8. FIND GUEST BY EMAIL
-- Look up guest details for "uday@example.com"
SELECT first_name, last_name, phone, loyalty_tier
FROM guests
WHERE email = 'uday@example.com';

-- 9. LOG HOUSEKEEPING
-- Record that "Maria" cleaned room 1 today
INSERT INTO housekeeping_logs (room_id, staff_name, notes)
VALUES (1, 'Maria', 'Replaced towels and restocked amenities');

-- 10. CANCEL A RESERVATION
-- Cancel reservation #2 (only if not already checked in)
INSERT INTO reservations (guest_id, room_id, check_in, check_out, status)
VALUES (1, 1, '2025-07-01', '2025-07-05', 'confirmed');

UPDATE reservations
SET status = 'cancelled'
WHERE id = 2 AND status = 'confirmed';

-- 11. VIEW ROOM CLEANING HISTORY
-- See all cleaning logs for room 1
SELECT staff_name, cleaned_at, notes
FROM housekeeping_logs
WHERE room_id = 1
ORDER BY cleaned_at DESC;

-- 12. FIND MOST POPULAR ROOM TYPE
-- Show room types by number of reservations
SELECT
    rt.name AS room_type,
    COUNT(*) AS bookings
FROM reservations res
JOIN rooms r ON res.room_id = r.id
JOIN room_types rt ON r.room_type_id = rt.id
GROUP BY rt.name
ORDER BY bookings DESC;
