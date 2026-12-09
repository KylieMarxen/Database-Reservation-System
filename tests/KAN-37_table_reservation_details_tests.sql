
-- ==========================================
-- The NULL Exceptions
-- Sprint 4 - KAN-37
-- Task 8.2: Test Table Reservation Details
-- User Story 8: View Table Reservation Details
-- ==========================================

USE tableready;

-- Prerequisite:
-- Run features/us8_table_reservation_details.sql
-- to create vw_table_reservations before testing.
--
-- Run against the original consolidated sample data.

START TRANSACTION;


-- ==========================================
-- TEST 1: View Existing Table Reservations
-- ==========================================

-- Table 1 on November 13, 2026
-- Expected:
-- 5 PM - Maria Lopez, party of 2, Booked
-- 7 PM - James Carter, party of 2, Booked

SELECT *
FROM vw_table_reservations
WHERE table_number = 1
  AND res_date = '2026-11-13'
ORDER BY res_time;


-- ==========================================
-- TEST 2: Update an Existing Reservation
-- ==========================================

-- Change James Carter's reservation
-- from 7 PM to 9 PM and party size from 2 to 1.
-- Expected: 1 row affected.

UPDATE Reservation
SET
    res_time = '21:00:00',
    party_size = 1
WHERE reservation_id = 2
  AND status = 'Booked';


-- ==========================================
-- TEST 3: Verify Updated Reservation Details
-- ==========================================

-- Expected:
-- 5 PM - Maria Lopez, party of 2, Booked
-- 9 PM - James Carter, party of 1, Booked

SELECT *
FROM vw_table_reservations
WHERE table_number = 1
  AND res_date = '2026-11-13'
ORDER BY res_time;


-- ==========================================
-- TEST 4: Verify Canceled Reservation Status
-- ==========================================

-- Table 7 on November 14, 2026
-- Expected:
-- 9 PM - James Carter, party of 3, Cancelled

SELECT *
FROM vw_table_reservations
WHERE table_number = 7
  AND res_date = '2026-11-14'
ORDER BY res_time;


-- ==========================================
-- TEST 5: Table With No Reservations
-- ==========================================

-- Table 2 on November 14, 2026
-- Expected: 0 rows

SELECT *
FROM vw_table_reservations
WHERE table_number = 2
  AND res_date = '2026-11-14'
ORDER BY res_time;


-- ==========================================
-- CLEANUP: Restore Original Data
-- ==========================================

ROLLBACK;

-- All tests complete.
