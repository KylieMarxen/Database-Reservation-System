
-- ==========================================
-- The NULL Exceptions
-- User Story 1: Create Reservation
-- Sprint 1 - Reservation Creation
-- ==========================================

USE tableready;

-- Prerequisite:
-- Run the consolidated database setup scripts first.
--
-- This file demonstrates creating a reservation
-- and verifying that it was stored successfully.

-- ==========================================
-- 1. Create a New Reservation
-- ==========================================

-- Customer 3: Aisha Patel
-- Table 5: Capacity 4
-- Date: November 15, 2026
-- Time: 7:00 PM
-- Party Size: 4

START TRANSACTION;

INSERT INTO Reservation (
    customer_id,
    table_id,
    res_date,
    res_time,
    party_size,
    status
)
VALUES (
    3,
    5,
    '2026-11-15',
    '19:00:00',
    4,
    'Booked'
);


-- ==========================================
-- 2. Verify Reservation Creation
-- ==========================================

SELECT
    r.reservation_id,
    c.first_name,
    c.last_name,
    t.table_number,
    t.capacity,
    r.res_date,
    r.res_time,
    r.party_size,
    r.status
FROM Reservation r
JOIN Customer c
    ON r.customer_id = c.customer_id
JOIN RestaurantTable t
    ON r.table_id = t.table_id
WHERE r.customer_id = 3
  AND r.table_id = 5
  AND r.res_date = '2026-11-15'
  AND r.res_time = '19:00:00';


-- ==========================================
-- 3. Restore Original Sample Data
-- ==========================================

-- Undo the demonstration INSERT so this file
-- can be executed again without double-booking.

ROLLBACK;
