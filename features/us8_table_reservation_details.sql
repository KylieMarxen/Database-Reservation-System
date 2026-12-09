
-- =============================================
-- The NULL Exceptions
-- User Story 8: View Table Reservation Details
-- Task 8.1 - KAN-36
-- =============================================

USE tableready;

-- Creates a view containing reservation details
-- for restaurant servers.

CREATE OR REPLACE VIEW vw_table_reservations AS
SELECT
    t.table_number,
    DATE_FORMAT(r.res_date, '%Y-%m-%d') AS res_date,
    r.res_time,
    c.first_name,
    c.last_name,
    r.party_size,
    r.status
FROM Reservation r
JOIN Customer c
    ON c.customer_id = r.customer_id
JOIN RestaurantTable t
    ON t.table_id = r.table_id;

-- Example: View reservations for Table 1
SELECT *
FROM vw_table_reservations
WHERE table_number = 1
  AND res_date = '2026-11-13'
ORDER BY res_time;
