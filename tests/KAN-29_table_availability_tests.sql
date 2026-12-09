
-- ==========================================
-- The NULL Exceptions
-- Sprint 3 - KAN-29
-- Task 5.3: Test and Document Table Availability
-- User Story 5: View Available Tables
-- ==========================================

USE tableready;

-- Run tests using a clean copy of the sample database.
-- Roll back the test reservation at the end.

START TRANSACTION;

-- ==========================================
-- TEST 1: Verify Canceled Reservation
-- ==========================================

-- Reservation 12 is canceled for Table 7
-- on November 14, 2026 at 9:00 PM.

SELECT
    reservation_id,
    table_id,
    DATE_FORMAT(res_date, '%Y-%m-%d') AS res_date,
    res_time,
    status
FROM Reservation
WHERE reservation_id = 12;


-- ==========================================
-- TEST 2: View Available Tables
-- ==========================================

-- Check availability for November 14 at 9 PM.
-- Expected: 9 available tables.
-- Table 3 is booked and excluded.
-- Table 7 is included because its reservation
-- was canceled.

SET @selected_date = '2026-11-14';
SET @selected_time = '21:00:00';

SELECT
    t.table_id,
    t.table_number,
    t.capacity
FROM RestaurantTable t
WHERE NOT EXISTS (
    SELECT 1
    FROM Reservation r
    WHERE r.table_id = t.table_id
      AND r.res_date = @selected_date
      AND r.res_time = @selected_time
      AND r.status = 'Booked'
)
ORDER BY t.table_number;


-- ==========================================
-- TEST 3: Party-Size Availability Filtering
-- ==========================================

-- Find tables for a party of 5 on November 13
-- at 7 PM.
-- Expected: Tables 9 and 10.
-- Tables 1-7 are too small.
-- Table 8 is booked.

SELECT
    table_id,
    table_number,
    capacity
FROM RestaurantTable
WHERE capacity >= 5
  AND table_id NOT IN (
      SELECT table_id
      FROM Reservation
      WHERE res_date = '2026-11-13'
        AND res_time = '19:00:00'
        AND status = 'Booked'
  )
ORDER BY capacity ASC;


-- ==========================================
-- TEST 4: Book an Available Table
-- ==========================================

-- Book Table 9 for a party of 5.
-- Expected: 1 row affected.

INSERT INTO Reservation (
    customer_id,
    table_id,
    res_date,
    res_time,
    party_size
)
VALUES (
    6,
    9,
    '2026-11-13',
    '19:00:00',
    5
);


-- ==========================================
-- TEST 5: Verify Availability Changed
-- ==========================================

-- Table 9 should no longer appear as available.
-- Expected: Only Table 10 remains.

SELECT
    table_id,
    table_number,
    capacity
FROM RestaurantTable
WHERE capacity >= 5
  AND table_id NOT IN (
      SELECT table_id
      FROM Reservation
      WHERE res_date = '2026-11-13'
        AND res_time = '19:00:00'
        AND status = 'Booked'
  )
ORDER BY capacity ASC;


-- ==========================================
-- TEST 6: Party Size Exceeds All Capacities
-- ==========================================

-- Search for a party of 9.
-- Expected: No available tables.
-- Maximum table capacity is 8.

SELECT
    table_id,
    table_number,
    capacity
FROM RestaurantTable
WHERE capacity >= 9
  AND table_id NOT IN (
      SELECT table_id
      FROM Reservation
      WHERE res_date = '2026-11-13'
        AND res_time = '19:00:00'
        AND status = 'Booked'
  )
ORDER BY capacity ASC;


-- ==========================================
-- CLEANUP: Restore Original Database State
-- ==========================================

-- Undo the temporary reservation created in Test 4.
ROLLBACK;

-- Tests complete.
