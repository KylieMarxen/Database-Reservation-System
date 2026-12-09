
-- ==========================================
-- The NULL Exceptions
-- Sprint 3 - KAN-32
-- Task 6.2: Cancellation and Rebooking Tests
-- User Story 6: Prevent Double Bookings
-- ==========================================

USE tableready;

-- Run against the original consolidated sample data.
-- Reservation 9: Table 6, Nov 14 at 7 PM, Booked.

START TRANSACTION;

-- TEST 1: Verify the original booking
SELECT
    reservation_id,
    customer_id,
    table_id,
    res_date,
    res_time,
    status
FROM Reservation
WHERE table_id = 6
  AND res_date = '2026-11-14'
  AND res_time = '19:00:00';


-- TEST 2: Attempt a double booking (EXPECTED FAILURE)
-- Execute separately in MySQL Workbench.
-- Expected: Duplicate entry error for uq_active_reservation.

-- INSERT INTO Reservation
--     (customer_id, table_id, res_date, res_time, party_size)
-- VALUES
--     (8, 6, '2026-11-14', '19:00:00', 4);


-- TEST 3: Cancel the original reservation
-- Expected: 1 row affected.

UPDATE Reservation
SET status = 'Cancelled'
WHERE reservation_id = 9
  AND status = 'Booked';


-- TEST 4: Rebook the canceled time slot
-- Expected: 1 row affected.

INSERT INTO Reservation
    (customer_id, table_id, res_date, res_time, party_size)
VALUES
    (8, 6, '2026-11-14', '19:00:00', 4);


-- TEST 5: Verify the new booking is protected (EXPECTED FAILURE)
-- Execute separately in MySQL Workbench.
-- Expected: Duplicate entry error for uq_active_reservation.

-- INSERT INTO Reservation
--     (customer_id, table_id, res_date, res_time, party_size)
-- VALUES
--     (10, 6, '2026-11-14', '19:00:00', 2);


-- TEST 6: Verify cancellation and rebooking
-- Expected: Original reservation is Cancelled.
-- New reservation is Booked.

SELECT
    reservation_id,
    customer_id,
    table_id,
    res_date,
    res_time,
    status
FROM Reservation
WHERE table_id = 6
  AND res_date = '2026-11-14'
  AND res_time = '19:00:00'
ORDER BY reservation_id;


-- CLEANUP: Restore original data
ROLLBACK;
