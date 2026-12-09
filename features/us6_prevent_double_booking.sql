
-- ==========================================
-- The NULL Exceptions
-- User Story 6: Prevent Double Bookings
-- ==========================================

USE tableready;

-- The double-booking prevention constraint is
-- installed by:
-- setup/03_active_booking_constraint.sql
--
-- The unique constraint uq_active_reservation
-- prevents multiple active reservations for
-- the same table, date, and exact time.
--
-- Canceled reservations have active_booking = NULL,
-- allowing their time slots to be rebooked.


-- ==========================================
-- 1. Verify the unique constraint exists
-- ==========================================

SHOW INDEX
FROM Reservation
WHERE Key_name = 'uq_active_reservation';


-- ==========================================
-- 2. View active reservations
-- ==========================================

SELECT
    reservation_id,
    table_id,
    res_date,
    res_time,
    status,
    active_booking
FROM Reservation
WHERE status = 'Booked'
ORDER BY res_date, res_time, table_id;


-- ==========================================
-- 3. Check for conflicting active bookings
-- ==========================================

-- Expected result: 0 rows

SELECT
    table_id,
    res_date,
    res_time,
    COUNT(*) AS active_booking_count
FROM Reservation
WHERE status = 'Booked'
GROUP BY
    table_id,
    res_date,
    res_time
HAVING COUNT(*) > 1;


-- ==========================================
-- 4. Verify canceled reservations
-- ==========================================

-- Canceled reservations should have
-- active_booking = NULL.

SELECT
    reservation_id,
    table_id,
    res_date,
    res_time,
    status,
    active_booking
FROM Reservation
WHERE status = 'Cancelled'
ORDER BY res_date, res_time;
