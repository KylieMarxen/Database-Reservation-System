

-- Search for available tables at the canceled reservation's slot
SET @selected_date = '2026-11-14';
SET @selected_time = '21:00:00';

-- Check the canceled reservation
SELECT
    reservation_id,
    table_id,
    res_date,
    res_time,
    status
FROM Reservation
WHERE reservation_id = 12;

-- Find available tables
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
