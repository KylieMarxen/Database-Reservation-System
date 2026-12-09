-- ========================================
-- The Null Exceptions
-- Sprint 3, KAN-28
-- Task 5.2: Implement Party-Size Filtering
-- ========================================

USE tableready;

-- Finds the available tables for a specific date, time, and party size. 
-- Filters out tables that are too small and that have a status of 'Booked'.

SELECT table_id, table_number, capacity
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
