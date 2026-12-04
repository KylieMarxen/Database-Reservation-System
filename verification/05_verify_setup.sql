-- The NULL Exceptions | Read-only verification for completed setup
-- Expected on a NEW install: 10 customers, 10 tables, 12 reservations.
-- Only SELECT / SHOW statements; no data changes.
USE tableready;

SHOW TABLES;
SELECT 'Customer' AS table_name, COUNT(*) AS row_count FROM Customer
UNION ALL
SELECT 'RestaurantTable', COUNT(*) FROM RestaurantTable
UNION ALL
SELECT 'Reservation', COUNT(*) FROM Reservation;

SHOW COLUMNS FROM Reservation LIKE 'active_booking';
SHOW INDEX FROM Reservation WHERE Key_name = 'uq_active_reservation';
SHOW TRIGGERS FROM tableready;

-- Confirm no two ACTIVE bookings share the same exact table/date/time.
SELECT table_id, res_date, res_time, COUNT(*) AS active_count
FROM Reservation
WHERE status = 'Booked'
GROUP BY table_id, res_date, res_time
HAVING COUNT(*) > 1;

-- Confirm a generated column value is populated for booked reservations
-- and NULL for cancelled reservations.
SELECT reservation_id, table_id, res_date, res_time, status, active_booking
FROM Reservation
ORDER BY reservation_id;
