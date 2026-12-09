
-- ==========================================
-- The NULL Exceptions
-- Sprint 1 - User Story 1
-- Test Reservation Creation
-- ==========================================

USE tableready;

-- Run against the consolidated sample database.
-- Successful test inserts will be rolled back.

START TRANSACTION;

-- ==========================================
-- TEST 1: Valid Reservation
-- ==========================================

-- Create a reservation for Customer 3
-- at Table 5 on November 15 at 7 PM.
-- Table 5 has capacity 4.
-- Expected: 1 row affected.

INSERT INTO Reservation (
    customer_id,
    table_id,
    res_date,
    res_time,
    party_size
)
VALUES (
    3,
    5,
    '2026-11-15',
    '19:00:00',
    4
);

-- Verify successful reservation creation
SELECT
    reservation_id,
    customer_id,
    table_id,
    res_date,
    res_time,
    party_size,
    status
FROM Reservation
WHERE customer_id = 3
  AND table_id = 5
  AND res_date = '2026-11-15'
  AND res_time = '19:00:00';


-- ==========================================
-- TEST 2: Party Size Exceeds Capacity
-- ==========================================

-- Table 1 has capacity 2.
-- Attempting party size 5 should be rejected.
-- Expected: NOT NULL constraint error.
-- Uncomment and execute separately.

-- INSERT INTO Reservation (
--     customer_id, table_id, res_date,
--     res_time, party_size
-- )
-- VALUES (
--     3, 1, '2026-11-15', '17:00:00', 5
-- );


-- ==========================================
-- TEST 3: Invalid Party Size (Zero)
-- ==========================================

-- Party size must be at least 1.
-- Expected: CHECK constraint violation.
-- Uncomment and execute separately.

-- INSERT INTO Reservation (
--     customer_id, table_id, res_date,
--     res_time, party_size
-- )
-- VALUES (
--     3, 4, '2026-11-15', '17:00:00', 0
-- );


-- ==========================================
-- TEST 4: Missing Reservation Time
-- ==========================================

-- Reservation time is required.
-- Expected: NOT NULL constraint error.
-- Uncomment and execute separately.

-- INSERT INTO Reservation (
--     customer_id, table_id, res_date,
--     res_time, party_size
-- )
-- VALUES (
--     3, 1, '2026-11-15', NULL, 2
-- );


-- ==========================================
-- CLEANUP: Restore Original Data
-- ==========================================

ROLLBACK;

-- Tests complete.
