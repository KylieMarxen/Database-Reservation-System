use tableready;

-- ==========================================
-- The NULL Exceptions
-- Sprint 2 - KAN-15
-- Prevent Conflicting Active Reservations
-- ==========================================

USE tableready;

-- Run once, after checking for existing active conflicts

ALTER TABLE Reservation
ADD COLUMN active_booking TINYINT
GENERATED ALWAYS AS (
    CASE
        WHEN status = 'Booked' THEN 1
        ELSE NULL
    END
) STORED;

ALTER TABLE Reservation
ADD CONSTRAINT uq_active_reservation
UNIQUE (
    table_id,
    res_date,
    res_time,
    active_booking
);

-- ==========================================
-- The Null Exceptions 
-- Sprint 3, KAN-30
-- Task 6.1: Test Double-Booking Prevention 
-- ========================================== 

-- Test 1: Positive Case 
-- Booking Table 2 on Nov 15 at 18:00
INSERT INTO Reservation (customer_id, table_id, res_date, res_time, party_size, status)
VALUES (3, 2, '2026-11-15', '18:00:00', 2, 'Booked');

-- Test 2: Negative Case 
-- Attempting to double-book Table 1 on Nov 13 at 19:00
INSERT INTO Reservation (customer_id, table_id, res_date, res_time, party_size, status)
VALUES (5, 1, '2026-11-13', '19:00:00', 2, 'Booked'); 

-- Test 3: Edge Case
-- Attempting to book the same table at the same time, but marking it as 'Cancelled'
-- Because of the generated column, a cancelled booking should NOT block the slot 
INSERT INTO Reservation (customer_id, table_id, res_date, res_time, party_size, status)
VALUES (4, 1, '2026-11-13', '19:00:00', 2, 'Cancelled');